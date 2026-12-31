import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StructuredAggregationQuery: Hashable, Sendable, JSON.Coded {
        public var aggregations: [Google.Firestore.Aggregation]?
        @Named("structuredQuery")
        public var structuredQuery: Google.Firestore.StructuredQuery?

        @inline(never)
        public init(aggregations: [Google.Firestore.Aggregation]? = nil, structuredQuery: Google.Firestore.StructuredQuery? = nil) {
            self.aggregations = aggregations
            self.structuredQuery = structuredQuery
        }
    }
}
