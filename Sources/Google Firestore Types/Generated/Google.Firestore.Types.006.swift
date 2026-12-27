public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1ChangeStream: Hashable, Sendable, JSON.Coded {
        @Named("collectionGroupScope")
        public var collectionGroupScope: Google.Firestore.GoogleFirestoreAdminV1CollectionGroupScope?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("databaseScope")
        public var databaseScope: JSON?
        public var etag: String?
        public var name: String?
        @Named("retentionPeriod")
        public var retentionPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            collectionGroupScope: Google.Firestore.GoogleFirestoreAdminV1CollectionGroupScope? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            databaseScope: JSON? = nil,
            etag: String? = nil,
            name: String? = nil,
            retentionPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.collectionGroupScope = collectionGroupScope
            self.createTime = createTime
            self.databaseScope = databaseScope
            self.etag = etag
            self.name = name
            self.retentionPeriod = retentionPeriod
            self.startTime = startTime
            self.updateTime = updateTime
        }
    }
}
