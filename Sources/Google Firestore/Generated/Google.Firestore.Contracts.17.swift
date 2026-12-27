public import Google_Firestore_Types

extension Google.Firestore.Path.Project {
    public struct Databases: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
    }
}

extension Google.Firestore.Path.Project {
    public var databases: Google.Firestore.Path.Project.Databases { .init(contract: contract, projectId: projectId) }
}

extension Google.Firestore.Path.Project.Databases {
    public func clone(
        databaseId: String,
        pitrSnapshot: Google.Firestore.GoogleFirestoreAdminV1PitrSnapshot,
        encryptionConfig: Google.Firestore.GoogleFirestoreAdminV1EncryptionConfig? = nil,
        tags: [String: String]? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation {
        try await self.contract.projects.databases.clone(
            projectId: self.projectId,
            GoogleFirestoreContracts.API.Projects.Databases.Request.Clone(databaseId: databaseId, pitrSnapshot: pitrSnapshot, encryptionConfig: encryptionConfig, tags: tags)
        )
    }

    public func list(showDeleted: Bool? = nil) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1ListDatabasesResponse {
        try await self.contract.projects.databases.list(projectId: self.projectId, GoogleFirestoreContracts.API.Projects.Databases.Request.ListQuery(showDeleted: showDeleted))
    }

    public func create(
        _ query: GoogleFirestoreContracts.API.Projects.Databases.Request.CreateQuery,
        _ request: GoogleFirestoreContracts.API.Projects.Databases.Request.Create
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation {
        try await self.contract.projects.databases.create(projectId: self.projectId, query, request)
    }

    public func restore(
        backup: String,
        databaseId: String,
        encryptionConfig: Google.Firestore.GoogleFirestoreAdminV1EncryptionConfig? = nil,
        tags: [String: String]? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation {
        try await self.contract.projects.databases.restore(
            projectId: self.projectId,
            GoogleFirestoreContracts.API.Projects.Databases.Request.Restore(backup: backup, databaseId: databaseId, encryptionConfig: encryptionConfig, tags: tags)
        )
    }
}
