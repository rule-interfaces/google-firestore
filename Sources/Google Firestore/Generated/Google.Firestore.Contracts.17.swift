public import Coder
public import Google_Firestore_Types
public import Google_Protocol_Buffers
public import IETF_RFC_3339

extension Google.Firestore.Path.Project {
    public struct Databases: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
    }
}

extension Google.Firestore.Path.Project {
    public var databases: Google.Firestore.Path.Project.Databases { .init(contract: contract, projectId: projectId) }
}

extension Google.Firestore.Path.Project.Databases {
    public func clone(
        databaseId: String,
        pitrSnapshot: Google.Firestore.GoogleFirestoreAdminV1PitrSnapshot,
        fields: String? = nil,
        encryptionConfig: Google.Firestore.GoogleFirestoreAdminV1EncryptionConfig? = nil,
        tags: [String: String]? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation {
        try await self.contract.projects.databases.clone(
            projectId: self.projectId,
            GoogleFirestoreContracts.API.Projects.Databases.Request.CloneQuery(fields: fields),
            GoogleFirestoreContracts.API.Projects.Databases.Request.Clone(databaseId: databaseId, pitrSnapshot: pitrSnapshot, encryptionConfig: encryptionConfig, tags: tags)
        )
    }

    public func list(showDeleted: Bool? = nil, fields: String? = nil) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1ListDatabasesResponse {
        try await self.contract.projects.databases.list(projectId: self.projectId, GoogleFirestoreContracts.API.Projects.Databases.Request.ListQuery(showDeleted: showDeleted, fields: fields))
    }

    public func create(
        databaseId: String? = nil,
        fields: String? = nil,
        appEngineIntegrationMode: GoogleFirestoreContracts.API.Projects.Databases.Request.Create.AppEngineIntegrationMode? = nil,
        cmekConfig: Google.Firestore.GoogleFirestoreAdminV1CmekConfig? = nil,
        concurrencyMode: GoogleFirestoreContracts.API.Projects.Databases.Request.Create.ConcurrencyMode? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        databaseEdition: GoogleFirestoreContracts.API.Projects.Databases.Request.Create.DatabaseEdition? = nil,
        deleteProtectionState: GoogleFirestoreContracts.API.Projects.Databases.Request.Create.DeleteProtectionState? = nil,
        deleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        earliestVersionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        etag: String? = nil,
        firestoreDataAccessMode: GoogleFirestoreContracts.API.Projects.Databases.Request.Create.FirestoreDataAccessMode? = nil,
        freeTier: Bool? = nil,
        keyPrefix: String? = nil,
        locationId: String? = nil,
        mongodbCompatibleDataAccessMode: GoogleFirestoreContracts.API.Projects.Databases.Request.Create.MongodbCompatibleDataAccessMode? = nil,
        name: String? = nil,
        pointInTimeRecoveryEnablement: GoogleFirestoreContracts.API.Projects.Databases.Request.Create.PointInTimeRecoveryEnablement? = nil,
        previousId: String? = nil,
        realtimeUpdatesMode: GoogleFirestoreContracts.API.Projects.Databases.Request.Create.RealtimeUpdatesMode? = nil,
        sourceInfo: Google.Firestore.GoogleFirestoreAdminV1SourceInfo? = nil,
        tags: [String: String]? = nil,
        type: GoogleFirestoreContracts.API.Projects.Databases.Request.Create.TypeValue? = nil,
        uid: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        versionRetentionPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation {
        try await self.contract.projects.databases.create(
            projectId: self.projectId,
            GoogleFirestoreContracts.API.Projects.Databases.Request.CreateQuery(databaseId: databaseId, fields: fields),
            GoogleFirestoreContracts.API.Projects.Databases.Request.Create(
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

    public func restore(
        backup: String,
        databaseId: String,
        fields: String? = nil,
        encryptionConfig: Google.Firestore.GoogleFirestoreAdminV1EncryptionConfig? = nil,
        tags: [String: String]? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation {
        try await self.contract.projects.databases.restore(
            projectId: self.projectId,
            GoogleFirestoreContracts.API.Projects.Databases.Request.RestoreQuery(fields: fields),
            GoogleFirestoreContracts.API.Projects.Databases.Request.Restore(backup: backup, databaseId: databaseId, encryptionConfig: encryptionConfig, tags: tags)
        )
    }
}
