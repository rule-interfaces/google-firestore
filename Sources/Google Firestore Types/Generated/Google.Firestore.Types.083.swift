import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationResult: Hashable, Sendable, JSON.Coded {
        @Named("aggregateFields")
        public var aggregateFields: [String: Google.Firestore.Value]?

        public init(aggregateFields: [String: Google.Firestore.Value]? = nil) {
            self.aggregateFields = aggregateFields
        }
    }
}
