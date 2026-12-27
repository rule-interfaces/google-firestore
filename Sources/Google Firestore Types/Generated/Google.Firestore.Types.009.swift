public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1TtlConfig: Hashable, Sendable, JSON.Coded {
        @Named("expirationOffset")
        public var expirationOffset: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        public var state: Google.Firestore.GoogleFirestoreAdminV1TtlConfig.State?

        public init(expirationOffset: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, state: Google.Firestore.GoogleFirestoreAdminV1TtlConfig.State? = nil) {
            self.expirationOffset = expirationOffset
            self.state = state
        }
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1TtlConfig.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "CREATING": .creating
            case "ACTIVE": .active
            case "NEEDS_REPAIR": .needsRepair
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .creating: "CREATING"
        case .active: "ACTIVE"
        case .needsRepair: "NEEDS_REPAIR"
        case .other(let value): value
        }
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1TtlConfig {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case creating
        case active
        case needsRepair
        case other(String)
    }
}
