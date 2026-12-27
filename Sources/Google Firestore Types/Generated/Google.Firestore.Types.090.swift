import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BloomFilter: Hashable, Sendable, JSON.Coded {
        public var bits: Google.Firestore.BitSequence?
        @Named("hashCount")
        public var hashCount: Int32?

        public init(bits: Google.Firestore.BitSequence? = nil, hashCount: Int32? = nil) {
            self.bits = bits
            self.hashCount = hashCount
        }
    }
}
