public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetChange: Hashable, Sendable, JSON.Coded {
        public var cause: Google.Firestore.Status?
        @Named("readTime")
        public var readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("resumeToken")
        public var resumeToken: IETF.RFC.`4648`.Base64.Bytes?
        @Named("targetChangeType")
        public var targetChangeType: Google.Firestore.TargetChange.TargetChangeType?
        @Named("targetIds")
        public var targetIds: [Int32]?

        public init(
            cause: Google.Firestore.Status? = nil,
            readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            resumeToken: IETF.RFC.`4648`.Base64.Bytes? = nil,
            targetChangeType: Google.Firestore.TargetChange.TargetChangeType? = nil,
            targetIds: [Int32]? = nil
        ) {
            self.cause = cause
            self.readTime = readTime
            self.resumeToken = resumeToken
            self.targetChangeType = targetChangeType
            self.targetIds = targetIds
        }
    }
}

extension Google.Firestore.TargetChange.TargetChangeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NO_CHANGE": .noChange
            case "ADD": .add
            case "REMOVE": .remove
            case "CURRENT": .current
            case "RESET": .reset
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noChange: "NO_CHANGE"
        case .add: "ADD"
        case .remove: "REMOVE"
        case .current: "CURRENT"
        case .reset: "RESET"
        case .other(let value): value
        }
    }
}

extension Google.Firestore.TargetChange {
    public enum TargetChangeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noChange
        case add
        case remove
        case current
        case reset
        case other(String)
    }
}
