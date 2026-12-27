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
    public struct RunAggregationQueryResponse: Hashable, Sendable, JSON.Coded {
        @Named("explainMetrics")
        public var explainMetrics: Google.Firestore.ExplainMetrics?
        @Named("readTime")
        public var readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var result: Google.Firestore.AggregationResult?
        public var transaction: IETF.RFC.`4648`.Base64.Bytes?

        public init(
            explainMetrics: Google.Firestore.ExplainMetrics? = nil,
            readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            result: Google.Firestore.AggregationResult? = nil,
            transaction: IETF.RFC.`4648`.Base64.Bytes? = nil
        ) {
            self.explainMetrics = explainMetrics
            self.readTime = readTime
            self.result = result
            self.transaction = transaction
        }
    }
}
