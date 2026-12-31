public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_Firestore_Types
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleFirestoreContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Databases: Databases.Interface, Sendable {
        public protocol Interface {
            var backupSchedules: GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules { get }
            var changeStreams: GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams { get }
            var collectionGroups: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups { get }
            var documents: GoogleFirestoreContracts.API.Projects.Databases.Documents { get }
            var operations: GoogleFirestoreContracts.API.Projects.Databases.Operations { get }
            var userCreds: GoogleFirestoreContracts.API.Projects.Databases.UserCreds { get }
            func bulkDeleteDocuments(
                projectId: String,
                databaseId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Request.BulkDeleteDocumentsQuery,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Request.BulkDeleteDocuments
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation
            func exportDocuments(
                projectId: String,
                databaseId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Request.ExportDocumentsQuery,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Request.ExportDocuments
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation
            func importDocuments(
                projectId: String,
                databaseId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Request.ImportDocumentsQuery,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Request.ImportDocuments
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation
            func clone(
                projectId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Request.CloneQuery,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Request.Clone
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation
            func list(
                projectId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Request.ListQuery
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1ListDatabasesResponse
            func create(
                projectId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Request.CreateQuery,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Request.Create
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation
            func get(
                projectId: String,
                databaseId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Request.GetQuery
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1Database
            func update(
                projectId: String,
                databaseId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Request.UpdateQuery,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Request.Update
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation
            func delete(
                projectId: String,
                databaseId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Request.DeleteQuery
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation
            func restore(
                projectId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Request.RestoreQuery,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Request.Restore
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases: HTTP.Interface {}

extension GoogleFirestoreContracts.API.Projects.Databases.BulkDeleteDocuments: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        HTTP.Segment.Value<String>(ending: ":bulkDeleteDocuments")
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Request.BulkDeleteDocumentsQuery.self)
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Request.BulkDeleteDocuments.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Clone: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases:clone"
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Request.CloneQuery.self)
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Request.Clone.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "databases"
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Request.ListQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Request.CreateQuery.self)
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Request.Create.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Request.GetQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Request.Update.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Request.DeleteQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.ExportDocuments: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        HTTP.Segment.Value<String>(ending: ":exportDocuments")
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Request.ExportDocumentsQuery.self)
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Request.ExportDocuments.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.ImportDocuments: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        HTTP.Segment.Value<String>(ending: ":importDocuments")
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Request.ImportDocumentsQuery.self)
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Request.ImportDocuments.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Restore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases:restore"
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Request.RestoreQuery.self)
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Request.Restore.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases {
    public enum Request {}
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BulkDeleteDocumentsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkDeleteDocuments: Hashable, Sendable, JSON.Coded {
        @Named("collectionIds")
        public var collectionIds: [String]?
        @Named("namespaceIds")
        public var namespaceIds: [String]?

        public init(collectionIds: [String]? = nil, namespaceIds: [String]? = nil) {
            self.collectionIds = collectionIds
            self.namespaceIds = namespaceIds
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CloneQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clone: Hashable, Sendable, JSON.Coded {
        @Named("databaseId")
        public var databaseId: String
        @Named("pitrSnapshot")
        public var pitrSnapshot: Google.Firestore.GoogleFirestoreAdminV1PitrSnapshot
        @Named("encryptionConfig")
        public var encryptionConfig: Google.Firestore.GoogleFirestoreAdminV1EncryptionConfig?
        public var tags: [String: String]?

        public init(
            databaseId: String,
            pitrSnapshot: Google.Firestore.GoogleFirestoreAdminV1PitrSnapshot,
            encryptionConfig: Google.Firestore.GoogleFirestoreAdminV1EncryptionConfig? = nil,
            tags: [String: String]? = nil
        ) {
            self.databaseId = databaseId
            self.pitrSnapshot = pitrSnapshot
            self.encryptionConfig = encryptionConfig
            self.tags = tags
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("showDeleted")
        public var showDeleted: Bool?
        public var fields: String?

        public init(showDeleted: Bool? = nil, fields: String? = nil) {
            self.showDeleted = showDeleted
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("databaseId")
        public var databaseId: String?
        public var fields: String?

        public init(databaseId: String? = nil, fields: String? = nil) {
            self.databaseId = databaseId
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("appEngineIntegrationMode")
        public var appEngineIntegrationMode: GoogleFirestoreContracts.API.Projects.Databases.Request.Create.AppEngineIntegrationMode?
        @Named("cmekConfig")
        public var cmekConfig: Google.Firestore.GoogleFirestoreAdminV1CmekConfig?
        @Named("concurrencyMode")
        public var concurrencyMode: GoogleFirestoreContracts.API.Projects.Databases.Request.Create.ConcurrencyMode?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("databaseEdition")
        public var databaseEdition: GoogleFirestoreContracts.API.Projects.Databases.Request.Create.DatabaseEdition?
        @Named("deleteProtectionState")
        public var deleteProtectionState: GoogleFirestoreContracts.API.Projects.Databases.Request.Create.DeleteProtectionState?
        @Named("deleteTime")
        public var deleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("earliestVersionTime")
        public var earliestVersionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var etag: String?
        @Named("firestoreDataAccessMode")
        public var firestoreDataAccessMode: GoogleFirestoreContracts.API.Projects.Databases.Request.Create.FirestoreDataAccessMode?
        @Named("freeTier")
        public var freeTier: Bool?
        @Named("keyPrefix")
        public var keyPrefix: String?
        @Named("locationId")
        public var locationId: String?
        @Named("mongodbCompatibleDataAccessMode")
        public var mongodbCompatibleDataAccessMode: GoogleFirestoreContracts.API.Projects.Databases.Request.Create.MongodbCompatibleDataAccessMode?
        public var name: String?
        @Named("pointInTimeRecoveryEnablement")
        public var pointInTimeRecoveryEnablement: GoogleFirestoreContracts.API.Projects.Databases.Request.Create.PointInTimeRecoveryEnablement?
        @Named("previousId")
        public var previousId: String?
        @Named("realtimeUpdatesMode")
        public var realtimeUpdatesMode: GoogleFirestoreContracts.API.Projects.Databases.Request.Create.RealtimeUpdatesMode?
        @Named("sourceInfo")
        public var sourceInfo: Google.Firestore.GoogleFirestoreAdminV1SourceInfo?
        public var tags: [String: String]?
        public var type: GoogleFirestoreContracts.API.Projects.Databases.Request.Create.TypeValue?
        public var uid: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("versionRetentionPeriod")
        public var versionRetentionPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(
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
        ) {
            self.appEngineIntegrationMode = appEngineIntegrationMode
            self.cmekConfig = cmekConfig
            self.concurrencyMode = concurrencyMode
            self.createTime = createTime
            self.databaseEdition = databaseEdition
            self.deleteProtectionState = deleteProtectionState
            self.deleteTime = deleteTime
            self.earliestVersionTime = earliestVersionTime
            self.etag = etag
            self.firestoreDataAccessMode = firestoreDataAccessMode
            self.freeTier = freeTier
            self.keyPrefix = keyPrefix
            self.locationId = locationId
            self.mongodbCompatibleDataAccessMode = mongodbCompatibleDataAccessMode
            self.name = name
            self.pointInTimeRecoveryEnablement = pointInTimeRecoveryEnablement
            self.previousId = previousId
            self.realtimeUpdatesMode = realtimeUpdatesMode
            self.sourceInfo = sourceInfo
            self.tags = tags
            self.type = type
            self.uid = uid
            self.updateTime = updateTime
            self.versionRetentionPeriod = versionRetentionPeriod
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.updateMask = updateMask
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("appEngineIntegrationMode")
        public var appEngineIntegrationMode: GoogleFirestoreContracts.API.Projects.Databases.Request.Update.AppEngineIntegrationMode?
        @Named("cmekConfig")
        public var cmekConfig: Google.Firestore.GoogleFirestoreAdminV1CmekConfig?
        @Named("concurrencyMode")
        public var concurrencyMode: GoogleFirestoreContracts.API.Projects.Databases.Request.Update.ConcurrencyMode?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("databaseEdition")
        public var databaseEdition: GoogleFirestoreContracts.API.Projects.Databases.Request.Update.DatabaseEdition?
        @Named("deleteProtectionState")
        public var deleteProtectionState: GoogleFirestoreContracts.API.Projects.Databases.Request.Update.DeleteProtectionState?
        @Named("deleteTime")
        public var deleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("earliestVersionTime")
        public var earliestVersionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var etag: String?
        @Named("firestoreDataAccessMode")
        public var firestoreDataAccessMode: GoogleFirestoreContracts.API.Projects.Databases.Request.Update.FirestoreDataAccessMode?
        @Named("freeTier")
        public var freeTier: Bool?
        @Named("keyPrefix")
        public var keyPrefix: String?
        @Named("locationId")
        public var locationId: String?
        @Named("mongodbCompatibleDataAccessMode")
        public var mongodbCompatibleDataAccessMode: GoogleFirestoreContracts.API.Projects.Databases.Request.Update.MongodbCompatibleDataAccessMode?
        public var name: String?
        @Named("pointInTimeRecoveryEnablement")
        public var pointInTimeRecoveryEnablement: GoogleFirestoreContracts.API.Projects.Databases.Request.Update.PointInTimeRecoveryEnablement?
        @Named("previousId")
        public var previousId: String?
        @Named("realtimeUpdatesMode")
        public var realtimeUpdatesMode: GoogleFirestoreContracts.API.Projects.Databases.Request.Update.RealtimeUpdatesMode?
        @Named("sourceInfo")
        public var sourceInfo: Google.Firestore.GoogleFirestoreAdminV1SourceInfo?
        public var tags: [String: String]?
        public var type: GoogleFirestoreContracts.API.Projects.Databases.Request.Update.TypeValue?
        public var uid: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("versionRetentionPeriod")
        public var versionRetentionPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(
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
        ) {
            self.appEngineIntegrationMode = appEngineIntegrationMode
            self.cmekConfig = cmekConfig
            self.concurrencyMode = concurrencyMode
            self.createTime = createTime
            self.databaseEdition = databaseEdition
            self.deleteProtectionState = deleteProtectionState
            self.deleteTime = deleteTime
            self.earliestVersionTime = earliestVersionTime
            self.etag = etag
            self.firestoreDataAccessMode = firestoreDataAccessMode
            self.freeTier = freeTier
            self.keyPrefix = keyPrefix
            self.locationId = locationId
            self.mongodbCompatibleDataAccessMode = mongodbCompatibleDataAccessMode
            self.name = name
            self.pointInTimeRecoveryEnablement = pointInTimeRecoveryEnablement
            self.previousId = previousId
            self.realtimeUpdatesMode = realtimeUpdatesMode
            self.sourceInfo = sourceInfo
            self.tags = tags
            self.type = type
            self.uid = uid
            self.updateTime = updateTime
            self.versionRetentionPeriod = versionRetentionPeriod
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var etag: String?
        public var fields: String?

        public init(etag: String? = nil, fields: String? = nil) {
            self.etag = etag
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ExportDocumentsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportDocuments: Hashable, Sendable, JSON.Coded {
        @Named("collectionIds")
        public var collectionIds: [String]?
        @Named("namespaceIds")
        public var namespaceIds: [String]?
        @Named("outputUriPrefix")
        public var outputUriPrefix: String?
        @Named("snapshotTime")
        public var snapshotTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(collectionIds: [String]? = nil, namespaceIds: [String]? = nil, outputUriPrefix: String? = nil, snapshotTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.collectionIds = collectionIds
            self.namespaceIds = namespaceIds
            self.outputUriPrefix = outputUriPrefix
            self.snapshotTime = snapshotTime
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ImportDocumentsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportDocuments: Hashable, Sendable, JSON.Coded {
        @Named("collectionIds")
        public var collectionIds: [String]?
        @Named("inputUriPrefix")
        public var inputUriPrefix: String?
        @Named("namespaceIds")
        public var namespaceIds: [String]?

        public init(collectionIds: [String]? = nil, inputUriPrefix: String? = nil, namespaceIds: [String]? = nil) {
            self.collectionIds = collectionIds
            self.inputUriPrefix = inputUriPrefix
            self.namespaceIds = namespaceIds
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RestoreQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restore: Hashable, Sendable, JSON.Coded {
        public var backup: String
        @Named("databaseId")
        public var databaseId: String
        @Named("encryptionConfig")
        public var encryptionConfig: Google.Firestore.GoogleFirestoreAdminV1EncryptionConfig?
        public var tags: [String: String]?

        public init(backup: String, databaseId: String, encryptionConfig: Google.Firestore.GoogleFirestoreAdminV1EncryptionConfig? = nil, tags: [String: String]? = nil) {
            self.backup = backup
            self.databaseId = databaseId
            self.encryptionConfig = encryptionConfig
            self.tags = tags
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Create.AppEngineIntegrationMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APP_ENGINE_INTEGRATION_MODE_UNSPECIFIED": .appEngineIntegrationModeUnspecified
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appEngineIntegrationModeUnspecified: "APP_ENGINE_INTEGRATION_MODE_UNSPECIFIED"
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Create.ConcurrencyMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONCURRENCY_MODE_UNSPECIFIED": .concurrencyModeUnspecified
            case "OPTIMISTIC": .optimistic
            case "PESSIMISTIC": .pessimistic
            case "OPTIMISTIC_WITH_ENTITY_GROUPS": .optimisticWithEntityGroups
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .concurrencyModeUnspecified: "CONCURRENCY_MODE_UNSPECIFIED"
        case .optimistic: "OPTIMISTIC"
        case .pessimistic: "PESSIMISTIC"
        case .optimisticWithEntityGroups: "OPTIMISTIC_WITH_ENTITY_GROUPS"
        case .other(let value): value
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Create.DatabaseEdition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATABASE_EDITION_UNSPECIFIED": .databaseEditionUnspecified
            case "STANDARD": .standard
            case "ENTERPRISE": .enterprise
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .databaseEditionUnspecified: "DATABASE_EDITION_UNSPECIFIED"
        case .standard: "STANDARD"
        case .enterprise: "ENTERPRISE"
        case .other(let value): value
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Create.DeleteProtectionState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DELETE_PROTECTION_STATE_UNSPECIFIED": .deleteProtectionStateUnspecified
            case "DELETE_PROTECTION_DISABLED": .deleteProtectionDisabled
            case "DELETE_PROTECTION_ENABLED": .deleteProtectionEnabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deleteProtectionStateUnspecified: "DELETE_PROTECTION_STATE_UNSPECIFIED"
        case .deleteProtectionDisabled: "DELETE_PROTECTION_DISABLED"
        case .deleteProtectionEnabled: "DELETE_PROTECTION_ENABLED"
        case .other(let value): value
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Create.FirestoreDataAccessMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_ACCESS_MODE_UNSPECIFIED": .dataAccessModeUnspecified
            case "DATA_ACCESS_MODE_ENABLED": .dataAccessModeEnabled
            case "DATA_ACCESS_MODE_DISABLED": .dataAccessModeDisabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataAccessModeUnspecified: "DATA_ACCESS_MODE_UNSPECIFIED"
        case .dataAccessModeEnabled: "DATA_ACCESS_MODE_ENABLED"
        case .dataAccessModeDisabled: "DATA_ACCESS_MODE_DISABLED"
        case .other(let value): value
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Create.MongodbCompatibleDataAccessMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_ACCESS_MODE_UNSPECIFIED": .dataAccessModeUnspecified
            case "DATA_ACCESS_MODE_ENABLED": .dataAccessModeEnabled
            case "DATA_ACCESS_MODE_DISABLED": .dataAccessModeDisabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataAccessModeUnspecified: "DATA_ACCESS_MODE_UNSPECIFIED"
        case .dataAccessModeEnabled: "DATA_ACCESS_MODE_ENABLED"
        case .dataAccessModeDisabled: "DATA_ACCESS_MODE_DISABLED"
        case .other(let value): value
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Create.PointInTimeRecoveryEnablement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POINT_IN_TIME_RECOVERY_ENABLEMENT_UNSPECIFIED": .pointInTimeRecoveryEnablementUnspecified
            case "POINT_IN_TIME_RECOVERY_ENABLED": .pointInTimeRecoveryEnabled
            case "POINT_IN_TIME_RECOVERY_DISABLED": .pointInTimeRecoveryDisabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pointInTimeRecoveryEnablementUnspecified: "POINT_IN_TIME_RECOVERY_ENABLEMENT_UNSPECIFIED"
        case .pointInTimeRecoveryEnabled: "POINT_IN_TIME_RECOVERY_ENABLED"
        case .pointInTimeRecoveryDisabled: "POINT_IN_TIME_RECOVERY_DISABLED"
        case .other(let value): value
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Create.RealtimeUpdatesMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REALTIME_UPDATES_MODE_UNSPECIFIED": .realtimeUpdatesModeUnspecified
            case "REALTIME_UPDATES_MODE_ENABLED": .realtimeUpdatesModeEnabled
            case "REALTIME_UPDATES_MODE_DISABLED": .realtimeUpdatesModeDisabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .realtimeUpdatesModeUnspecified: "REALTIME_UPDATES_MODE_UNSPECIFIED"
        case .realtimeUpdatesModeEnabled: "REALTIME_UPDATES_MODE_ENABLED"
        case .realtimeUpdatesModeDisabled: "REALTIME_UPDATES_MODE_DISABLED"
        case .other(let value): value
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATABASE_TYPE_UNSPECIFIED": .databaseTypeUnspecified
            case "FIRESTORE_NATIVE": .firestoreNative
            case "DATASTORE_MODE": .datastoreMode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .databaseTypeUnspecified: "DATABASE_TYPE_UNSPECIFIED"
        case .firestoreNative: "FIRESTORE_NATIVE"
        case .datastoreMode: "DATASTORE_MODE"
        case .other(let value): value
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Create {
    public enum AppEngineIntegrationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appEngineIntegrationModeUnspecified
        case enabled
        case disabled
        case other(String)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Create {
    public enum ConcurrencyMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case concurrencyModeUnspecified
        case optimistic
        case pessimistic
        case optimisticWithEntityGroups
        case other(String)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Create {
    public enum DatabaseEdition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case databaseEditionUnspecified
        case standard
        case enterprise
        case other(String)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Create {
    public enum DeleteProtectionState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deleteProtectionStateUnspecified
        case deleteProtectionDisabled
        case deleteProtectionEnabled
        case other(String)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Create {
    public enum FirestoreDataAccessMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataAccessModeUnspecified
        case dataAccessModeEnabled
        case dataAccessModeDisabled
        case other(String)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Create {
    public enum MongodbCompatibleDataAccessMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataAccessModeUnspecified
        case dataAccessModeEnabled
        case dataAccessModeDisabled
        case other(String)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Create {
    public enum PointInTimeRecoveryEnablement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pointInTimeRecoveryEnablementUnspecified
        case pointInTimeRecoveryEnabled
        case pointInTimeRecoveryDisabled
        case other(String)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Create {
    public enum RealtimeUpdatesMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case realtimeUpdatesModeUnspecified
        case realtimeUpdatesModeEnabled
        case realtimeUpdatesModeDisabled
        case other(String)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case databaseTypeUnspecified
        case firestoreNative
        case datastoreMode
        case other(String)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Update.AppEngineIntegrationMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APP_ENGINE_INTEGRATION_MODE_UNSPECIFIED": .appEngineIntegrationModeUnspecified
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appEngineIntegrationModeUnspecified: "APP_ENGINE_INTEGRATION_MODE_UNSPECIFIED"
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Update.ConcurrencyMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONCURRENCY_MODE_UNSPECIFIED": .concurrencyModeUnspecified
            case "OPTIMISTIC": .optimistic
            case "PESSIMISTIC": .pessimistic
            case "OPTIMISTIC_WITH_ENTITY_GROUPS": .optimisticWithEntityGroups
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .concurrencyModeUnspecified: "CONCURRENCY_MODE_UNSPECIFIED"
        case .optimistic: "OPTIMISTIC"
        case .pessimistic: "PESSIMISTIC"
        case .optimisticWithEntityGroups: "OPTIMISTIC_WITH_ENTITY_GROUPS"
        case .other(let value): value
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Update.DatabaseEdition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATABASE_EDITION_UNSPECIFIED": .databaseEditionUnspecified
            case "STANDARD": .standard
            case "ENTERPRISE": .enterprise
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .databaseEditionUnspecified: "DATABASE_EDITION_UNSPECIFIED"
        case .standard: "STANDARD"
        case .enterprise: "ENTERPRISE"
        case .other(let value): value
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Update.DeleteProtectionState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DELETE_PROTECTION_STATE_UNSPECIFIED": .deleteProtectionStateUnspecified
            case "DELETE_PROTECTION_DISABLED": .deleteProtectionDisabled
            case "DELETE_PROTECTION_ENABLED": .deleteProtectionEnabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deleteProtectionStateUnspecified: "DELETE_PROTECTION_STATE_UNSPECIFIED"
        case .deleteProtectionDisabled: "DELETE_PROTECTION_DISABLED"
        case .deleteProtectionEnabled: "DELETE_PROTECTION_ENABLED"
        case .other(let value): value
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Update.FirestoreDataAccessMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_ACCESS_MODE_UNSPECIFIED": .dataAccessModeUnspecified
            case "DATA_ACCESS_MODE_ENABLED": .dataAccessModeEnabled
            case "DATA_ACCESS_MODE_DISABLED": .dataAccessModeDisabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataAccessModeUnspecified: "DATA_ACCESS_MODE_UNSPECIFIED"
        case .dataAccessModeEnabled: "DATA_ACCESS_MODE_ENABLED"
        case .dataAccessModeDisabled: "DATA_ACCESS_MODE_DISABLED"
        case .other(let value): value
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Update.MongodbCompatibleDataAccessMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_ACCESS_MODE_UNSPECIFIED": .dataAccessModeUnspecified
            case "DATA_ACCESS_MODE_ENABLED": .dataAccessModeEnabled
            case "DATA_ACCESS_MODE_DISABLED": .dataAccessModeDisabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataAccessModeUnspecified: "DATA_ACCESS_MODE_UNSPECIFIED"
        case .dataAccessModeEnabled: "DATA_ACCESS_MODE_ENABLED"
        case .dataAccessModeDisabled: "DATA_ACCESS_MODE_DISABLED"
        case .other(let value): value
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Update.PointInTimeRecoveryEnablement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POINT_IN_TIME_RECOVERY_ENABLEMENT_UNSPECIFIED": .pointInTimeRecoveryEnablementUnspecified
            case "POINT_IN_TIME_RECOVERY_ENABLED": .pointInTimeRecoveryEnabled
            case "POINT_IN_TIME_RECOVERY_DISABLED": .pointInTimeRecoveryDisabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pointInTimeRecoveryEnablementUnspecified: "POINT_IN_TIME_RECOVERY_ENABLEMENT_UNSPECIFIED"
        case .pointInTimeRecoveryEnabled: "POINT_IN_TIME_RECOVERY_ENABLED"
        case .pointInTimeRecoveryDisabled: "POINT_IN_TIME_RECOVERY_DISABLED"
        case .other(let value): value
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Update.RealtimeUpdatesMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REALTIME_UPDATES_MODE_UNSPECIFIED": .realtimeUpdatesModeUnspecified
            case "REALTIME_UPDATES_MODE_ENABLED": .realtimeUpdatesModeEnabled
            case "REALTIME_UPDATES_MODE_DISABLED": .realtimeUpdatesModeDisabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .realtimeUpdatesModeUnspecified: "REALTIME_UPDATES_MODE_UNSPECIFIED"
        case .realtimeUpdatesModeEnabled: "REALTIME_UPDATES_MODE_ENABLED"
        case .realtimeUpdatesModeDisabled: "REALTIME_UPDATES_MODE_DISABLED"
        case .other(let value): value
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Update.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATABASE_TYPE_UNSPECIFIED": .databaseTypeUnspecified
            case "FIRESTORE_NATIVE": .firestoreNative
            case "DATASTORE_MODE": .datastoreMode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .databaseTypeUnspecified: "DATABASE_TYPE_UNSPECIFIED"
        case .firestoreNative: "FIRESTORE_NATIVE"
        case .datastoreMode: "DATASTORE_MODE"
        case .other(let value): value
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Update {
    public enum AppEngineIntegrationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appEngineIntegrationModeUnspecified
        case enabled
        case disabled
        case other(String)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Update {
    public enum ConcurrencyMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case concurrencyModeUnspecified
        case optimistic
        case pessimistic
        case optimisticWithEntityGroups
        case other(String)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Update {
    public enum DatabaseEdition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case databaseEditionUnspecified
        case standard
        case enterprise
        case other(String)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Update {
    public enum DeleteProtectionState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deleteProtectionStateUnspecified
        case deleteProtectionDisabled
        case deleteProtectionEnabled
        case other(String)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Update {
    public enum FirestoreDataAccessMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataAccessModeUnspecified
        case dataAccessModeEnabled
        case dataAccessModeDisabled
        case other(String)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Update {
    public enum MongodbCompatibleDataAccessMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataAccessModeUnspecified
        case dataAccessModeEnabled
        case dataAccessModeDisabled
        case other(String)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Update {
    public enum PointInTimeRecoveryEnablement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pointInTimeRecoveryEnablementUnspecified
        case pointInTimeRecoveryEnabled
        case pointInTimeRecoveryDisabled
        case other(String)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Update {
    public enum RealtimeUpdatesMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case realtimeUpdatesModeUnspecified
        case realtimeUpdatesModeEnabled
        case realtimeUpdatesModeDisabled
        case other(String)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case databaseTypeUnspecified
        case firestoreNative
        case datastoreMode
        case other(String)
    }
}
