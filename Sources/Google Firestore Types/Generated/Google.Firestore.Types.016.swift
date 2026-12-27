import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentMask: Hashable, Sendable, JSON.Coded {
        @Named("fieldPaths")
        public var fieldPaths: [String]?

        public init(fieldPaths: [String]? = nil) {
            self.fieldPaths = fieldPaths
        }
    }
}
