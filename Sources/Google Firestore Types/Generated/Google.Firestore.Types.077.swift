import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionSelector: Hashable, Sendable, JSON.Coded {
        @Named("allDescendants")
        public var allDescendants: Bool?
        @Named("collectionId")
        public var collectionId: String?

        public init(allDescendants: Bool? = nil, collectionId: String? = nil) {
            self.allDescendants = allDescendants
            self.collectionId = collectionId
        }
    }
}
