import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListenResponse: Hashable, Sendable, JSON.Coded {
        @Named("documentChange")
        public var documentChange: Google.Firestore.DocumentChange?
        @Named("documentDelete")
        public var documentDelete: Google.Firestore.DocumentDelete?
        @Named("documentRemove")
        public var documentRemove: Google.Firestore.DocumentRemove?
        public var filter: Google.Firestore.ExistenceFilter?
        @Named("targetChange")
        public var targetChange: Google.Firestore.TargetChange?

        public init(
            documentChange: Google.Firestore.DocumentChange? = nil,
            documentDelete: Google.Firestore.DocumentDelete? = nil,
            documentRemove: Google.Firestore.DocumentRemove? = nil,
            filter: Google.Firestore.ExistenceFilter? = nil,
            targetChange: Google.Firestore.TargetChange? = nil
        ) {
            self.documentChange = documentChange
            self.documentDelete = documentDelete
            self.documentRemove = documentRemove
            self.filter = filter
            self.targetChange = targetChange
        }
    }
}
