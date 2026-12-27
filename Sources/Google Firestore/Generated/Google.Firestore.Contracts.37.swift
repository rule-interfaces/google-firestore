public import Google_Firestore_Types
public import JSON

extension Google.Firestore.Path.Project.Database {
    public struct UserCred: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
        package let databaseId: String
        package let userCredId: String
    }
}

extension Google.Firestore.Path.Project.Database {
    public func userCred(_ userCredId: String) -> Google.Firestore.Path.Project.Database.UserCred { .init(contract: contract, projectId: projectId, databaseId: databaseId, userCredId: userCredId) }
}

extension Google.Firestore.Path.Project.Database.UserCred {
    public func get() async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1UserCreds {
        try await self.contract.projects.databases.userCreds.get(projectId: self.projectId, databaseId: self.databaseId, userCredId: self.userCredId)
    }

    public func delete() async throws(Google.Firestore.Failure) {
        try await self.contract.projects.databases.userCreds.delete(projectId: self.projectId, databaseId: self.databaseId, userCredId: self.userCredId)
    }

    public func disable(_ request: JSON) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1UserCreds {
        try await self.contract.projects.databases.userCreds.disable(projectId: self.projectId, databaseId: self.databaseId, userCredId: self.userCredId, request)
    }

    public func enable(_ request: JSON) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1UserCreds {
        try await self.contract.projects.databases.userCreds.enable(projectId: self.projectId, databaseId: self.databaseId, userCredId: self.userCredId, request)
    }

    public func resetPassword(_ request: JSON) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1UserCreds {
        try await self.contract.projects.databases.userCreds.resetPassword(projectId: self.projectId, databaseId: self.databaseId, userCredId: self.userCredId, request)
    }
}
