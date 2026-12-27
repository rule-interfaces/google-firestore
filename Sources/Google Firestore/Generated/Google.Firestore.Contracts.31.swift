public import Google_Firestore_Types

extension Google.Firestore.Path.Project.Database.CollectionGroup {
    public struct Field: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
        package let databaseId: String
        package let collectionGroupId: String
        package let fieldId: String
    }
}

extension Google.Firestore.Path.Project.Database.CollectionGroup {
    public func field(_ fieldId: String) -> Google.Firestore.Path.Project.Database.CollectionGroup.Field {
        .init(contract: contract, projectId: projectId, databaseId: databaseId, collectionGroupId: collectionGroupId, fieldId: fieldId)
    }
}

extension Google.Firestore.Path.Project.Database.CollectionGroup.Field {
    public func get() async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1Field {
        try await self.contract.projects.databases.collectionGroups.fields.get(projectId: self.projectId, databaseId: self.databaseId, collectionGroupId: self.collectionGroupId, fieldId: self.fieldId)
    }

    public func update(
        _ query: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Request.UpdateQuery,
        _ request: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Request.Update
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation {
        try await self.contract.projects.databases.collectionGroups.fields.update(
            projectId: self.projectId,
            databaseId: self.databaseId,
            collectionGroupId: self.collectionGroupId,
            fieldId: self.fieldId,
            query,
            request
        )
    }
}
