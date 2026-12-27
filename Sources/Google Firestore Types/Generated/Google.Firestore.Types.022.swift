public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BeginTransactionResponse: Hashable, Sendable, JSON.Coded {
        public var transaction: IETF.RFC.`4648`.Base64.Bytes?

        public init(transaction: IETF.RFC.`4648`.Base64.Bytes? = nil) {
            self.transaction = transaction
        }
    }
}
