public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sum: Hashable, Sendable, JSON.Coded {
        public var field: Google.Firestore.FieldReference?

        public init(field: Google.Firestore.FieldReference? = nil) {
            self.field = field
        }
    }
}
