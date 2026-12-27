public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1VectorConfig: Hashable, Sendable, JSON.Coded {
        public var dimension: Int32?
        public var flat: JSON?

        public init(dimension: Int32? = nil, flat: JSON? = nil) {
            self.dimension = dimension
            self.flat = flat
        }
    }
}
