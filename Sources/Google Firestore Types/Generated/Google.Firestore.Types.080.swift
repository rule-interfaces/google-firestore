import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        @Named("compositeFilter")
        public var compositeFilter: Google.Firestore.CompositeFilter?
        @Named("fieldFilter")
        public var fieldFilter: Google.Firestore.FieldFilter?
        @Named("unaryFilter")
        public var unaryFilter: Google.Firestore.UnaryFilter?

        public init(compositeFilter: Google.Firestore.CompositeFilter? = nil, fieldFilter: Google.Firestore.FieldFilter? = nil, unaryFilter: Google.Firestore.UnaryFilter? = nil) {
            self.compositeFilter = compositeFilter
            self.fieldFilter = fieldFilter
            self.unaryFilter = unaryFilter
        }
    }
}
