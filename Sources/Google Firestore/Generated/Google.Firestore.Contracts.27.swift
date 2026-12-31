public import Google_Firestore_Types

extension Google.Firestore.Path.Project.Database {
    public struct ChangeStream: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
        package let databaseId: String
        package let changeStreamId: String
    }
}

extension Google.Firestore.Path.Project.Database {
    public func changeStream(_ changeStreamId: String) -> Google.Firestore.Path.Project.Database.ChangeStream {
        .init(contract: contract, projectId: projectId, databaseId: databaseId, changeStreamId: changeStreamId)
    }
}

extension Google.Firestore.Path.Project.Database.ChangeStream {
    public func get(fields: String? = nil) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1ChangeStream {
        try await self.contract.projects.databases.changeStreams.get(
            projectId: self.projectId,
            databaseId: self.databaseId,
            changeStreamId: self.changeStreamId,
            GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request.GetQuery(fields: fields)
        )
    }

    public func delete(etag: String? = nil) async throws(Google.Firestore.Failure) {
        try await self.contract.projects.databases.changeStreams.delete(
            projectId: self.projectId,
            databaseId: self.databaseId,
            changeStreamId: self.changeStreamId,
            GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request.DeleteQuery(etag: etag)
        )
    }
}
