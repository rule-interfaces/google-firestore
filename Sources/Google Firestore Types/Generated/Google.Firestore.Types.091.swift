import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldReference: Hashable, Sendable, JSON.Coded {
        @Named("fieldPath")
        public var fieldPath: String?

        public init(fieldPath: String? = nil) {
            self.fieldPath = fieldPath
        }
    }
}
