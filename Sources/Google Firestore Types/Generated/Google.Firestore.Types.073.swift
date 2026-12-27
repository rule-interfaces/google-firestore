import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExistenceFilter: Hashable, Sendable, JSON.Coded {
        public var count: Int32?
        @Named("targetId")
        public var targetId: Int32?
        @Named("unchangedNames")
        public var unchangedNames: Google.Firestore.BloomFilter?

        public init(count: Int32? = nil, targetId: Int32? = nil, unchangedNames: Google.Firestore.BloomFilter? = nil) {
            self.count = count
            self.targetId = targetId
            self.unchangedNames = unchangedNames
        }
    }
}
