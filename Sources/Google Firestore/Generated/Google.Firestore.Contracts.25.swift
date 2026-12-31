public import Coder
public import Google_Firestore_Types
public import IETF_RFC_3339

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
    public func list(fields: String? = nil) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1ListUserCredsResponse {
        try await self.contract.projects.databases.userCreds.list(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.ListQuery(fields: fields)
        )
    }

    public func create(
        userCredsId: String? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        name: String? = nil,
        resourceIdentity: Google.Firestore.GoogleFirestoreAdminV1ResourceIdentity? = nil,
        securePassword: String? = nil,
        state: GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.Create.State? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1UserCreds {
        try await self.contract.projects.databases.userCreds.create(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.CreateQuery(userCredsId: userCredsId, fields: fields),
            GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.Create(
                createTime: createTime,
                name: name,
                resourceIdentity: resourceIdentity,
                securePassword: securePassword,
                state: state,
                updateTime: updateTime
            )
        )
    }
}
