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
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var documents: Google.Firestore.DocumentsTarget?
        @Named("expectedCount")
        public var expectedCount: Int32?
        public var once: Bool?
        public var query: Google.Firestore.QueryTarget?
        @Named("readTime")
        public var readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("resumeToken")
        public var resumeToken: IETF.RFC.`4648`.Base64.Bytes?
        @Named("targetId")
        public var targetId: Int32?

        @inline(never)
        public init(
            documents: Google.Firestore.DocumentsTarget? = nil,
            expectedCount: Int32? = nil,
            once: Bool? = nil,
            query: Google.Firestore.QueryTarget? = nil,
            readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            resumeToken: IETF.RFC.`4648`.Base64.Bytes? = nil,
            targetId: Int32? = nil
        ) {
            self.documents = documents
            self.expectedCount = expectedCount
            self.once = once
            self.query = query
            self.readTime = readTime
            self.resumeToken = resumeToken
            self.targetId = targetId
        }
    }
}
