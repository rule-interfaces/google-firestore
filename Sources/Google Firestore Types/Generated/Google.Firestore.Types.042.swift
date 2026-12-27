public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1UserCreds: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        @Named("resourceIdentity")
        public var resourceIdentity: Google.Firestore.GoogleFirestoreAdminV1ResourceIdentity?
        @Named("securePassword")
        public var securePassword: String?
        public var state: Google.Firestore.GoogleFirestoreAdminV1UserCreds.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            resourceIdentity: Google.Firestore.GoogleFirestoreAdminV1ResourceIdentity? = nil,
            securePassword: String? = nil,
            state: Google.Firestore.GoogleFirestoreAdminV1UserCreds.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.name = name
            self.resourceIdentity = resourceIdentity
            self.securePassword = securePassword
            self.state = state
            self.updateTime = updateTime
        }
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1UserCreds.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1UserCreds {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case enabled
        case disabled
        case other(String)
    }
}
