public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitResponse: Hashable, Sendable, JSON.Coded {
        @Named("commitTime")
        public var commitTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("writeResults")
        public var writeResults: [Google.Firestore.WriteResult]?

        public init(commitTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, writeResults: [Google.Firestore.WriteResult]? = nil) {
            self.commitTime = commitTime
            self.writeResults = writeResults
        }
    }
}
