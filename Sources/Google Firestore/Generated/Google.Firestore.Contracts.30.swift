public import Google_Firestore_Types

extension Google.Firestore.Path.Project.Database.CollectionGroup {
    public struct Indexes: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
        package let databaseId: String
        package let collectionGroupId: String
    }
}

extension Google.Firestore.Path.Project.Database.CollectionGroup {
    public var indexes: Google.Firestore.Path.Project.Database.CollectionGroup.Indexes {
        .init(contract: contract, projectId: projectId, databaseId: databaseId, collectionGroupId: collectionGroupId)
    }
}

extension Google.Firestore.Path.Project.Database.CollectionGroup.Indexes {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1ListIndexesResponse {
        try await self.contract.projects.databases.collectionGroups.indexes.list(
            projectId: self.projectId,
            databaseId: self.databaseId,
            collectionGroupId: self.collectionGroupId,
            GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        _ query: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.CreateQuery,
        _ request: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation {
        try await self.contract.projects.databases.collectionGroups.indexes.create(projectId: self.projectId, databaseId: self.databaseId, collectionGroupId: self.collectionGroupId, query, request)
    }
}
