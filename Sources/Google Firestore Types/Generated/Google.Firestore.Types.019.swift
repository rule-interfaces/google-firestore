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
    public struct BatchGetDocumentsResponse: Hashable, Sendable, JSON.Coded {
        public var found: Google.Firestore.Document?
        public var missing: String?
        @Named("readTime")
        public var readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var transaction: IETF.RFC.`4648`.Base64.Bytes?

        public init(found: Google.Firestore.Document? = nil, missing: String? = nil, readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, transaction: IETF.RFC.`4648`.Base64.Bytes? = nil) {
            self.found = found
            self.missing = missing
            self.readTime = readTime
            self.transaction = transaction
        }
    }
}
