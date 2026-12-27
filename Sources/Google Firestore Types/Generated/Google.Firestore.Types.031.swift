public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WriteResponse: Hashable, Sendable, JSON.Coded {
        @Named("commitTime")
        public var commitTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("streamId")
        public var streamId: String?
        @Named("streamToken")
        public var streamToken: IETF.RFC.`4648`.Base64.Bytes?
        @Named("writeResults")
        public var writeResults: [Google.Firestore.WriteResult]?

        public init(
            commitTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            streamId: String? = nil,
            streamToken: IETF.RFC.`4648`.Base64.Bytes? = nil,
            writeResults: [Google.Firestore.WriteResult]? = nil
        ) {
            self.commitTime = commitTime
            self.streamId = streamId
            self.streamToken = streamToken
            self.writeResults = writeResults
        }
    }
}
