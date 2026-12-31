public import Google_Firestore_Types

extension Google.Firestore.Path.Project.Database.CollectionGroup {
    public struct Fields: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
        package let databaseId: String
        package let collectionGroupId: String
    }
}

extension Google.Firestore.Path.Project.Database.CollectionGroup {
    public var fields: Google.Firestore.Path.Project.Database.CollectionGroup.Fields { .init(contract: contract, projectId: projectId, databaseId: databaseId, collectionGroupId: collectionGroupId) }
}

extension Google.Firestore.Path.Project.Database.CollectionGroup.Fields {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1ListFieldsResponse {
        try await self.contract.projects.databases.collectionGroups.fields.list(
            projectId: self.projectId,
            databaseId: self.databaseId,
            collectionGroupId: self.collectionGroupId,
            GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}
