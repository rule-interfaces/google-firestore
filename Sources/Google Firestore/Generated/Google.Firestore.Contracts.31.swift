public import Coder
public import Google_Firestore_Types
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form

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
    public func get(fields: String? = nil) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1Field {
        try await self.contract.projects.databases.collectionGroups.fields.get(
            projectId: self.projectId,
            databaseId: self.databaseId,
            collectionGroupId: self.collectionGroupId,
            fieldId: self.fieldId,
            GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        indexConfig: Google.Firestore.GoogleFirestoreAdminV1IndexConfig? = nil,
        name: String? = nil,
        ttlConfig: Google.Firestore.GoogleFirestoreAdminV1TtlConfig? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation {
        try await self.contract.projects.databases.collectionGroups.fields.update(
            projectId: self.projectId,
            databaseId: self.databaseId,
            collectionGroupId: self.collectionGroupId,
            fieldId: self.fieldId,
            GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Request.Update(indexConfig: indexConfig, name: name, ttlConfig: ttlConfig)
        )
    }
}
