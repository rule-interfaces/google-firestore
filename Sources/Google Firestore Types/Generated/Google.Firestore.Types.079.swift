public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projection: Hashable, Sendable, JSON.Coded {
        public var fields: [Google.Firestore.FieldReference]?

        public init(fields: [Google.Firestore.FieldReference]? = nil) {
            self.fields = fields
        }
    }
}
