public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1Backup: Hashable, Sendable, JSON.Coded {
        public var database: String?
        @Named("databaseUid")
        public var databaseUid: String?
        @Named("expireTime")
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        @Named("snapshotTime")
        public var snapshotTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: Google.Firestore.GoogleFirestoreAdminV1Backup.State?
        public var stats: Google.Firestore.GoogleFirestoreAdminV1Stats?

        public init(
            database: String? = nil,
            databaseUid: String? = nil,
            expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            snapshotTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: Google.Firestore.GoogleFirestoreAdminV1Backup.State? = nil,
            stats: Google.Firestore.GoogleFirestoreAdminV1Stats? = nil
        ) {
            self.database = database
            self.databaseUid = databaseUid
            self.expireTime = expireTime
            self.name = name
            self.snapshotTime = snapshotTime
            self.state = state
            self.stats = stats
        }
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1Backup.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "CREATING": .creating
            case "READY": .ready
            case "NOT_AVAILABLE": .notAvailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .creating: "CREATING"
        case .ready: "READY"
        case .notAvailable: "NOT_AVAILABLE"
        case .other(let value): value
        }
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1Backup {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case creating
        case ready
        case notAvailable
        case other(String)
    }
}
