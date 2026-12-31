public import Coder
public import Google_Firestore_Types
public import Google_Protocol_Buffers
public import IETF_RFC_3339

extension Google.Firestore.Path.Project {
    public struct Database: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
        package let databaseId: String
    }
}

extension Google.Firestore.Path.Project {
    public func database(_ databaseId: String) -> Google.Firestore.Path.Project.Database { .init(contract: contract, projectId: projectId, databaseId: databaseId) }
}

extension Google.Firestore.Path.Project.Database {
    public func bulkDeleteDocuments(
        fields: String? = nil,
        collectionIds: [String]? = nil,
        namespaceIds: [String]? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation {
        try await self.contract.projects.databases.bulkDeleteDocuments(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.Request.BulkDeleteDocumentsQuery(fields: fields),
            GoogleFirestoreContracts.API.Projects.Databases.Request.BulkDeleteDocuments(collectionIds: collectionIds, namespaceIds: namespaceIds)
        )
    }

    public func get(fields: String? = nil) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1Database {
        try await self.contract.projects.databases.get(projectId: self.projectId, databaseId: self.databaseId, GoogleFirestoreContracts.API.Projects.Databases.Request.GetQuery(fields: fields))
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        appEngineIntegrationMode: GoogleFirestoreContracts.API.Projects.Databases.Request.Update.AppEngineIntegrationMode? = nil,
        cmekConfig: Google.Firestore.GoogleFirestoreAdminV1CmekConfig? = nil,
        concurrencyMode: GoogleFirestoreContracts.API.Projects.Databases.Request.Update.ConcurrencyMode? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        databaseEdition: GoogleFirestoreContracts.API.Projects.Databases.Request.Update.DatabaseEdition? = nil,
        deleteProtectionState: GoogleFirestoreContracts.API.Projects.Databases.Request.Update.DeleteProtectionState? = nil,
        deleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        earliestVersionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        etag: String? = nil,
        firestoreDataAccessMode: GoogleFirestoreContracts.API.Projects.Databases.Request.Update.FirestoreDataAccessMode? = nil,
        freeTier: Bool? = nil,
        keyPrefix: String? = nil,
        locationId: String? = nil,
        mongodbCompatibleDataAccessMode: GoogleFirestoreContracts.API.Projects.Databases.Request.Update.MongodbCompatibleDataAccessMode? = nil,
        name: String? = nil,
        pointInTimeRecoveryEnablement: GoogleFirestoreContracts.API.Projects.Databases.Request.Update.PointInTimeRecoveryEnablement? = nil,
        previousId: String? = nil,
        realtimeUpdatesMode: GoogleFirestoreContracts.API.Projects.Databases.Request.Update.RealtimeUpdatesMode? = nil,
        sourceInfo: Google.Firestore.GoogleFirestoreAdminV1SourceInfo? = nil,
        tags: [String: String]? = nil,
        type: GoogleFirestoreContracts.API.Projects.Databases.Request.Update.TypeValue? = nil,
        uid: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        versionRetentionPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation {
        try await self.contract.projects.databases.update(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleFirestoreContracts.API.Projects.Databases.Request.Update(
                appEngineIntegrationMode: appEngineIntegrationMode,
                cmekConfig: cmekConfig,
                concurrencyMode: concurrencyMode,
                createTime: createTime,
                databaseEdition: databaseEdition,
                deleteProtectionState: deleteProtectionState,
                deleteTime: deleteTime,
                earliestVersionTime: earliestVersionTime,
                etag: etag,
                firestoreDataAccessMode: firestoreDataAccessMode,
                freeTier: freeTier,
                keyPrefix: keyPrefix,
                locationId: locationId,
                mongodbCompatibleDataAccessMode: mongodbCompatibleDataAccessMode,
                name: name,
                pointInTimeRecoveryEnablement: pointInTimeRecoveryEnablement,
                previousId: previousId,
                realtimeUpdatesMode: realtimeUpdatesMode,
                sourceInfo: sourceInfo,
                tags: tags,
                type: type,
                uid: uid,
                updateTime: updateTime,
                versionRetentionPeriod: versionRetentionPeriod
            )
        )
    }

    public func delete(etag: String? = nil, fields: String? = nil) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation {
        try await self.contract.projects.databases.delete(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.Request.DeleteQuery(etag: etag, fields: fields)
        )
    }

    public func exportDocuments(
        fields: String? = nil,
        collectionIds: [String]? = nil,
        namespaceIds: [String]? = nil,
        outputUriPrefix: String? = nil,
        snapshotTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation {
        try await self.contract.projects.databases.exportDocuments(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.Request.ExportDocumentsQuery(fields: fields),
            GoogleFirestoreContracts.API.Projects.Databases.Request.ExportDocuments(
                collectionIds: collectionIds,
                namespaceIds: namespaceIds,
                outputUriPrefix: outputUriPrefix,
                snapshotTime: snapshotTime
            )
        )
    }

    public func importDocuments(
        fields: String? = nil,
        collectionIds: [String]? = nil,
        inputUriPrefix: String? = nil,
        namespaceIds: [String]? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation {
        try await self.contract.projects.databases.importDocuments(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.Request.ImportDocumentsQuery(fields: fields),
            GoogleFirestoreContracts.API.Projects.Databases.Request.ImportDocuments(collectionIds: collectionIds, inputUriPrefix: inputUriPrefix, namespaceIds: namespaceIds)
        )
    }
}
