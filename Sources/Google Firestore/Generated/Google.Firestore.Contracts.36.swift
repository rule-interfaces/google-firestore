public import Google_Firestore_Types
public import JSON

extension Google.Firestore.Path.Project.Database {
    public struct Operation: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
        package let databaseId: String
        package let operationId: String
    }
}

extension Google.Firestore.Path.Project.Database {
    public func operation(_ operationId: String) -> Google.Firestore.Path.Project.Database.Operation {
        .init(contract: contract, projectId: projectId, databaseId: databaseId, operationId: operationId)
    }
}

extension Google.Firestore.Path.Project.Database.Operation {
    public func cancel(_ request: JSON) async throws(Google.Firestore.Failure) {
        try await self.contract.projects.databases.operations.cancel(projectId: self.projectId, databaseId: self.databaseId, operationId: self.operationId, request)
    }

    public func get(fields: String? = nil) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation {
        try await self.contract.projects.databases.operations.get(
            projectId: self.projectId,
            databaseId: self.databaseId,
            operationId: self.operationId,
            GoogleFirestoreContracts.API.Projects.Databases.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.Firestore.Failure) {
        try await self.contract.projects.databases.operations.delete(projectId: self.projectId, databaseId: self.databaseId, operationId: self.operationId)
    }
}
