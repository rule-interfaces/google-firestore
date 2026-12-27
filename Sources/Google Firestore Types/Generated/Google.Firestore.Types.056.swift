public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadOnly: Hashable, Sendable, JSON.Coded {
        @Named("readTime")
        public var readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.readTime = readTime
        }
    }
}
