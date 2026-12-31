public import Google_Firestore_Types

extension Google.Firestore.Path.Project.Database.CollectionGroup {
    public struct Index: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
        package let databaseId: String
        package let collectionGroupId: String
        package let indexId: String
    }
}

extension Google.Firestore.Path.Project.Database.CollectionGroup {
    public func index(_ indexId: String) -> Google.Firestore.Path.Project.Database.CollectionGroup.Index {
        .init(contract: contract, projectId: projectId, databaseId: databaseId, collectionGroupId: collectionGroupId, indexId: indexId)
    }
}

extension Google.Firestore.Path.Project.Database.CollectionGroup.Index {
    public func get(fields: String? = nil) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1Index {
        try await self.contract.projects.databases.collectionGroups.indexes.get(
            projectId: self.projectId,
            databaseId: self.databaseId,
            collectionGroupId: self.collectionGroupId,
            indexId: self.indexId,
            GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.Firestore.Failure) {
        try await self.contract.projects.databases.collectionGroups.indexes.delete(
            projectId: self.projectId,
            databaseId: self.databaseId,
            collectionGroupId: self.collectionGroupId,
            indexId: self.indexId
        )
    }
}
