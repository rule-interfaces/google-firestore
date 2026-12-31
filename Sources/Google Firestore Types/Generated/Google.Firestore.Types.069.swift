import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryTarget: Hashable, Sendable, JSON.Coded {
        public var parent: String?
        @Named("structuredQuery")
        public var structuredQuery: Google.Firestore.StructuredQuery?

        @inline(never)
        public init(parent: String? = nil, structuredQuery: Google.Firestore.StructuredQuery? = nil) {
            self.parent = parent
            self.structuredQuery = structuredQuery
        }
    }
}
