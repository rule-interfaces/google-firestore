public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1Database: Hashable, Sendable, JSON.Coded {
        @Named("appEngineIntegrationMode")
        public var appEngineIntegrationMode: Google.Firestore.GoogleFirestoreAdminV1Database.AppEngineIntegrationMode?
        @Named("cmekConfig")
        public var cmekConfig: Google.Firestore.GoogleFirestoreAdminV1CmekConfig?
        @Named("concurrencyMode")
        public var concurrencyMode: Google.Firestore.GoogleFirestoreAdminV1Database.ConcurrencyMode?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("databaseEdition")
        public var databaseEdition: Google.Firestore.GoogleFirestoreAdminV1Database.DatabaseEdition?
        @Named("deleteProtectionState")
        public var deleteProtectionState: Google.Firestore.GoogleFirestoreAdminV1Database.DeleteProtectionState?
        @Named("deleteTime")
        public var deleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("earliestVersionTime")
        public var earliestVersionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var etag: String?
        @Named("firestoreDataAccessMode")
        public var firestoreDataAccessMode: Google.Firestore.GoogleFirestoreAdminV1Database.FirestoreDataAccessMode?
        @Named("freeTier")
        public var freeTier: Bool?
        @Named("keyPrefix")
        public var keyPrefix: String?
        @Named("locationId")
        public var locationId: String?
        @Named("mongodbCompatibleDataAccessMode")
        public var mongodbCompatibleDataAccessMode: Google.Firestore.GoogleFirestoreAdminV1Database.MongodbCompatibleDataAccessMode?
        public var name: String?
        @Named("pointInTimeRecoveryEnablement")
        public var pointInTimeRecoveryEnablement: Google.Firestore.GoogleFirestoreAdminV1Database.PointInTimeRecoveryEnablement?
        @Named("previousId")
        public var previousId: String?
        @Named("realtimeUpdatesMode")
        public var realtimeUpdatesMode: Google.Firestore.GoogleFirestoreAdminV1Database.RealtimeUpdatesMode?
        @Named("sourceInfo")
        public var sourceInfo: Google.Firestore.GoogleFirestoreAdminV1SourceInfo?
        public var tags: [String: String]?
        public var type: Google.Firestore.GoogleFirestoreAdminV1Database.TypeValue?
        public var uid: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("versionRetentionPeriod")
        public var versionRetentionPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(
            appEngineIntegrationMode: Google.Firestore.GoogleFirestoreAdminV1Database.AppEngineIntegrationMode? = nil,
            cmekConfig: Google.Firestore.GoogleFirestoreAdminV1CmekConfig? = nil,
            concurrencyMode: Google.Firestore.GoogleFirestoreAdminV1Database.ConcurrencyMode? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            databaseEdition: Google.Firestore.GoogleFirestoreAdminV1Database.DatabaseEdition? = nil,
            deleteProtectionState: Google.Firestore.GoogleFirestoreAdminV1Database.DeleteProtectionState? = nil,
            deleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            earliestVersionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            etag: String? = nil,
            firestoreDataAccessMode: Google.Firestore.GoogleFirestoreAdminV1Database.FirestoreDataAccessMode? = nil,
            freeTier: Bool? = nil,
            keyPrefix: String? = nil,
            locationId: String? = nil,
            mongodbCompatibleDataAccessMode: Google.Firestore.GoogleFirestoreAdminV1Database.MongodbCompatibleDataAccessMode? = nil,
            name: String? = nil,
            pointInTimeRecoveryEnablement: Google.Firestore.GoogleFirestoreAdminV1Database.PointInTimeRecoveryEnablement? = nil,
            previousId: String? = nil,
            realtimeUpdatesMode: Google.Firestore.GoogleFirestoreAdminV1Database.RealtimeUpdatesMode? = nil,
            sourceInfo: Google.Firestore.GoogleFirestoreAdminV1SourceInfo? = nil,
            tags: [String: String]? = nil,
            type: Google.Firestore.GoogleFirestoreAdminV1Database.TypeValue? = nil,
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

extension Google.Firestore.GoogleFirestoreAdminV1Database.AppEngineIntegrationMode {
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

extension Google.Firestore.GoogleFirestoreAdminV1Database.ConcurrencyMode {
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

extension Google.Firestore.GoogleFirestoreAdminV1Database.DatabaseEdition {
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

extension Google.Firestore.GoogleFirestoreAdminV1Database.DeleteProtectionState {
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

extension Google.Firestore.GoogleFirestoreAdminV1Database.FirestoreDataAccessMode {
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

extension Google.Firestore.GoogleFirestoreAdminV1Database.MongodbCompatibleDataAccessMode {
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

extension Google.Firestore.GoogleFirestoreAdminV1Database.PointInTimeRecoveryEnablement {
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

extension Google.Firestore.GoogleFirestoreAdminV1Database.RealtimeUpdatesMode {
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

extension Google.Firestore.GoogleFirestoreAdminV1Database.TypeValue {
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

extension Google.Firestore.GoogleFirestoreAdminV1Database {
    public enum AppEngineIntegrationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appEngineIntegrationModeUnspecified
        case enabled
        case disabled
        case other(String)
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1Database {
    public enum ConcurrencyMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case concurrencyModeUnspecified
        case optimistic
        case pessimistic
        case optimisticWithEntityGroups
        case other(String)
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1Database {
    public enum DatabaseEdition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case databaseEditionUnspecified
        case standard
        case enterprise
        case other(String)
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1Database {
    public enum DeleteProtectionState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deleteProtectionStateUnspecified
        case deleteProtectionDisabled
        case deleteProtectionEnabled
        case other(String)
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1Database {
    public enum FirestoreDataAccessMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataAccessModeUnspecified
        case dataAccessModeEnabled
        case dataAccessModeDisabled
        case other(String)
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1Database {
    public enum MongodbCompatibleDataAccessMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataAccessModeUnspecified
        case dataAccessModeEnabled
        case dataAccessModeDisabled
        case other(String)
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1Database {
    public enum PointInTimeRecoveryEnablement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pointInTimeRecoveryEnablementUnspecified
        case pointInTimeRecoveryEnabled
        case pointInTimeRecoveryDisabled
        case other(String)
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1Database {
    public enum RealtimeUpdatesMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case realtimeUpdatesModeUnspecified
        case realtimeUpdatesModeEnabled
        case realtimeUpdatesModeDisabled
        case other(String)
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1Database {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case databaseTypeUnspecified
        case firestoreNative
        case datastoreMode
        case other(String)
    }
}
