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
    public struct GoogleFirestoreAdminV1PitrSnapshot: Hashable, Sendable, JSON.Coded {
        public var database: String?
        @Named("databaseUid")
        public var databaseUid: IETF.RFC.`4648`.Base64.Bytes?
        @Named("snapshotTime")
        public var snapshotTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(database: String? = nil, databaseUid: IETF.RFC.`4648`.Base64.Bytes? = nil, snapshotTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.database = database
            self.databaseUid = databaseUid
            self.snapshotTime = snapshotTime
        }
    }
}
