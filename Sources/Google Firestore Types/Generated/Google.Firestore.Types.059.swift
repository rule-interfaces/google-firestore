import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentTransform: Hashable, Sendable, JSON.Coded {
        public var document: String?
        @Named("fieldTransforms")
        public var fieldTransforms: [Google.Firestore.FieldTransform]?

        public init(document: String? = nil, fieldTransforms: [Google.Firestore.FieldTransform]? = nil) {
            self.document = document
            self.fieldTransforms = fieldTransforms
        }
    }
}
