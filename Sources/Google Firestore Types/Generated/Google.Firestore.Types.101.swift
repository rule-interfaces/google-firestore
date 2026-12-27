public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BitSequence: Hashable, Sendable, JSON.Coded {
        public var bitmap: IETF.RFC.`4648`.Base64.Bytes?
        public var padding: Int32?

        public init(bitmap: IETF.RFC.`4648`.Base64.Bytes? = nil, padding: Int32? = nil) {
            self.bitmap = bitmap
            self.padding = padding
        }
    }
}
