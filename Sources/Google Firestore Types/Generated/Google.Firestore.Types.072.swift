public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentRemove: Hashable, Sendable, JSON.Coded {
        public var document: String?
        @Named("readTime")
        public var readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("removedTargetIds")
        public var removedTargetIds: [Int32]?

        public init(document: String? = nil, readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, removedTargetIds: [Int32]? = nil) {
            self.document = document
            self.readTime = readTime
            self.removedTargetIds = removedTargetIds
        }
    }
}
