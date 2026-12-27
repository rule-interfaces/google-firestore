public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WriteResult: Hashable, Sendable, JSON.Coded {
        @Named("transformResults")
        public var transformResults: [Google.Firestore.Value]?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(transformResults: [Google.Firestore.Value]? = nil, updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.transformResults = transformResults
            self.updateTime = updateTime
        }
    }
}
