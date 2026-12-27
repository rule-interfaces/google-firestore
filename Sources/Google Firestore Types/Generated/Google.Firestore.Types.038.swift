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
    public struct RunQueryResponse: Hashable, Sendable, JSON.Coded {
        public var document: Google.Firestore.Document?
        public var done: Bool?
        @Named("explainMetrics")
        public var explainMetrics: Google.Firestore.ExplainMetrics?
        @Named("readTime")
        public var readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("skippedResults")
        public var skippedResults: Int32?
        public var transaction: IETF.RFC.`4648`.Base64.Bytes?

        public init(
            document: Google.Firestore.Document? = nil,
            done: Bool? = nil,
            explainMetrics: Google.Firestore.ExplainMetrics? = nil,
            readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            skippedResults: Int32? = nil,
            transaction: IETF.RFC.`4648`.Base64.Bytes? = nil
        ) {
            self.document = document
            self.done = done
            self.explainMetrics = explainMetrics
            self.readTime = readTime
            self.skippedResults = skippedResults
            self.transaction = transaction
        }
    }
}
