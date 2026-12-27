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
    public struct ExecutePipelineResponse: Hashable, Sendable, JSON.Coded {
        @Named("executionTime")
        public var executionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("explainStats")
        public var explainStats: Google.Firestore.ExplainStats?
        public var results: [Google.Firestore.Document]?
        public var transaction: IETF.RFC.`4648`.Base64.Bytes?

        public init(
            executionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            explainStats: Google.Firestore.ExplainStats? = nil,
            results: [Google.Firestore.Document]? = nil,
            transaction: IETF.RFC.`4648`.Base64.Bytes? = nil
        ) {
            self.executionTime = executionTime
            self.explainStats = explainStats
            self.results = results
            self.transaction = transaction
        }
    }
}
