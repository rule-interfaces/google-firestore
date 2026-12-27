public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Precondition: Hashable, Sendable, JSON.Coded {
        public var exists: Bool?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(exists: Bool? = nil, updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.exists = exists
            self.updateTime = updateTime
        }
    }
}
