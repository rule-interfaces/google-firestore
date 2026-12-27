public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArrayValue: Hashable, Sendable, JSON.Coded {
        public var values: [Google.Firestore.Value]?

        public init(values: [Google.Firestore.Value]? = nil) {
            self.values = values
        }
    }
}
