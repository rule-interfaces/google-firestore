import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlanSummary: Hashable, Sendable, JSON.Coded {
        @Named("indexesUsed")
        public var indexesUsed: [[String: JSON]]?

        public init(indexesUsed: [[String: JSON]]? = nil) {
            self.indexesUsed = indexesUsed
        }
    }
}
