import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadWrite: Hashable, Sendable, JSON.Coded {
        @Named("concurrencyMode")
        public var concurrencyMode: Google.Firestore.ReadWrite.ConcurrencyMode?
        @Named("retryTransaction")
        public var retryTransaction: IETF.RFC.`4648`.Base64.Bytes?

        public init(concurrencyMode: Google.Firestore.ReadWrite.ConcurrencyMode? = nil, retryTransaction: IETF.RFC.`4648`.Base64.Bytes? = nil) {
            self.concurrencyMode = concurrencyMode
            self.retryTransaction = retryTransaction
        }
    }
}

extension Google.Firestore.ReadWrite.ConcurrencyMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONCURRENCY_MODE_UNSPECIFIED": .concurrencyModeUnspecified
            case "OPTIMISTIC": .optimistic
            case "PESSIMISTIC": .pessimistic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .concurrencyModeUnspecified: "CONCURRENCY_MODE_UNSPECIFIED"
        case .optimistic: "OPTIMISTIC"
        case .pessimistic: "PESSIMISTIC"
        case .other(let value): value
        }
    }
}

extension Google.Firestore.ReadWrite {
    public enum ConcurrencyMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case concurrencyModeUnspecified
        case optimistic
        case pessimistic
        case other(String)
    }
}
