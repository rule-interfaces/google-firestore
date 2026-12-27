public import Google_Firestore_Types

extension Google.Firestore.Path.Project.Database {
    public struct ChangeStreams: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
        package let databaseId: String
    }
}

extension Google.Firestore.Path.Project.Database {
    public var changeStreams: Google.Firestore.Path.Project.Database.ChangeStreams { .init(contract: contract, projectId: projectId, databaseId: databaseId) }
}

extension Google.Firestore.Path.Project.Database.ChangeStreams {
    public func list() async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1ListChangeStreamsResponse {
        try await self.contract.projects.databases.changeStreams.list(projectId: self.projectId, databaseId: self.databaseId)
    }

    public func create(
        _ query: GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request.CreateQuery,
        _ request: GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request.Create
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1ChangeStream {
        try await self.contract.projects.databases.changeStreams.create(projectId: self.projectId, databaseId: self.databaseId, query, request)
    }
}
