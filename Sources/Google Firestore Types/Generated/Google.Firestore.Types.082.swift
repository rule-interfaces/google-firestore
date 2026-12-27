import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExplainMetrics: Hashable, Sendable, JSON.Coded {
        @Named("executionStats")
        public var executionStats: Google.Firestore.ExecutionStats?
        @Named("planSummary")
        public var planSummary: Google.Firestore.PlanSummary?

        public init(executionStats: Google.Firestore.ExecutionStats? = nil, planSummary: Google.Firestore.PlanSummary? = nil) {
            self.executionStats = executionStats
            self.planSummary = planSummary
        }
    }
}
