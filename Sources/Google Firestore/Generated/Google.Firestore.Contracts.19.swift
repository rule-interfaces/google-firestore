public import Coder
public import Google_Firestore_Types
public import IETF_RFC_3339

extension Google.Firestore.Path.Project {
    public struct Database: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
        package let databaseId: String
    }
}

extension Google.Firestore.Path.Project {
    public func database(_ databaseId: String) -> Google.Firestore.Path.Project.Database { .init(contract: contract, projectId: projectId, databaseId: databaseId) }
}

extension Google.Firestore.Path.Project.Database {
    public func bulkDeleteDocuments(collectionIds: [String]? = nil, namespaceIds: [String]? = nil) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation {
        try await self.contract.projects.databases.bulkDeleteDocuments(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.Request.BulkDeleteDocuments(collectionIds: collectionIds, namespaceIds: namespaceIds)
        )
    }

    public func get() async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1Database {
        try await self.contract.projects.databases.get(projectId: self.projectId, databaseId: self.databaseId)
    }

    public func update(
        _ query: GoogleFirestoreContracts.API.Projects.Databases.Request.UpdateQuery,
        _ request: GoogleFirestoreContracts.API.Projects.Databases.Request.Update
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation {
        try await self.contract.projects.databases.update(projectId: self.projectId, databaseId: self.databaseId, query, request)
    }

    public func delete(etag: String? = nil) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation {
        try await self.contract.projects.databases.delete(projectId: self.projectId, databaseId: self.databaseId, GoogleFirestoreContracts.API.Projects.Databases.Request.DeleteQuery(etag: etag))
    }

    public func exportDocuments(
        collectionIds: [String]? = nil,
        namespaceIds: [String]? = nil,
        outputUriPrefix: String? = nil,
        snapshotTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation {
        try await self.contract.projects.databases.exportDocuments(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.Request.ExportDocuments(
                collectionIds: collectionIds,
                namespaceIds: namespaceIds,
                outputUriPrefix: outputUriPrefix,
                snapshotTime: snapshotTime
            )
        )
    }

    public func importDocuments(
        collectionIds: [String]? = nil,
        inputUriPrefix: String? = nil,
        namespaceIds: [String]? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation {
        try await self.contract.projects.databases.importDocuments(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.Request.ImportDocuments(collectionIds: collectionIds, inputUriPrefix: inputUriPrefix, namespaceIds: namespaceIds)
        )
    }
}
