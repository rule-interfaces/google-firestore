import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Write: Hashable, Sendable, JSON.Coded {
        @Named("currentDocument")
        public var currentDocument: Google.Firestore.Precondition?
        public var delete: String?
        public var transform: Google.Firestore.DocumentTransform?
        public var update: Google.Firestore.Document?
        @Named("updateMask")
        public var updateMask: Google.Firestore.DocumentMask?
        @Named("updateTransforms")
        public var updateTransforms: [Google.Firestore.FieldTransform]?

        public init(
            currentDocument: Google.Firestore.Precondition? = nil,
            delete: String? = nil,
            transform: Google.Firestore.DocumentTransform? = nil,
            update: Google.Firestore.Document? = nil,
            updateMask: Google.Firestore.DocumentMask? = nil,
            updateTransforms: [Google.Firestore.FieldTransform]? = nil
        ) {
            self.currentDocument = currentDocument
            self.delete = delete
            self.transform = transform
            self.update = update
            self.updateMask = updateMask
            self.updateTransforms = updateTransforms
        }
    }
}
