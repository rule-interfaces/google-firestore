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
    public func list(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1ListIndexesResponse {
        try await self.contract.projects.databases.collectionGroups.indexes.list(
            projectId: self.projectId,
            databaseId: self.databaseId,
            collectionGroupId: self.collectionGroupId,
            GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        apiScope: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create.ApiScope? = nil,
        density: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create.Density? = nil,
        fields: [Google.Firestore.GoogleFirestoreAdminV1IndexField]? = nil,
        multikey: Bool? = nil,
        name: String? = nil,
        queryScope: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create.QueryScope? = nil,
        searchIndexOptions: Google.Firestore.GoogleFirestoreAdminV1SearchIndexOptions? = nil,
        shardCount: Int32? = nil,
        state: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create.State? = nil,
        unique: Bool? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation {
        try await self.contract.projects.databases.collectionGroups.indexes.create(
            projectId: self.projectId,
            databaseId: self.databaseId,
            collectionGroupId: self.collectionGroupId,
            GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create(
                apiScope: apiScope,
                density: density,
                fields: fields,
                multikey: multikey,
                name: name,
                queryScope: queryScope,
                searchIndexOptions: searchIndexOptions,
                shardCount: shardCount,
                state: state,
                unique: unique
            )
        )
    }
}
