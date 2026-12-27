public import Google_Firestore_Types

extension Google.Firestore.Path.Project.Database {
    public struct UserCreds: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
        package let databaseId: String
    }
}

extension Google.Firestore.Path.Project.Database {
    public var userCreds: Google.Firestore.Path.Project.Database.UserCreds { .init(contract: contract, projectId: projectId, databaseId: databaseId) }
}

extension Google.Firestore.Path.Project.Database.UserCreds {
    public func list() async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1ListUserCredsResponse {
        try await self.contract.projects.databases.userCreds.list(projectId: self.projectId, databaseId: self.databaseId)
    }

    public func create(
        _ query: GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.CreateQuery,
        _ request: GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.Create
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1UserCreds {
        try await self.contract.projects.databases.userCreds.create(projectId: self.projectId, databaseId: self.databaseId, query, request)
    }
}
