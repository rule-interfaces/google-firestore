public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1Stats: Hashable, Sendable, JSON.Coded {
        @Named("documentCount")
        public var documentCount: Coder::Coder.Text<Int64>?
        @Named("indexCount")
        public var indexCount: Coder::Coder.Text<Int64>?
        @Named("sizeBytes")
        public var sizeBytes: Coder::Coder.Text<Int64>?

        public init(documentCount: Coder::Coder.Text<Int64>? = nil, indexCount: Coder::Coder.Text<Int64>? = nil, sizeBytes: Coder::Coder.Text<Int64>? = nil) {
            self.documentCount = documentCount
            self.indexCount = indexCount
            self.sizeBytes = sizeBytes
        }
    }
}
