public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MapValue: Hashable, Sendable, JSON.Coded {
        public var fields: [String: Google.Firestore.Value]?

        public init(fields: [String: Google.Firestore.Value]? = nil) {
            self.fields = fields
        }
    }
}
