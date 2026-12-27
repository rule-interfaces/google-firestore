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
    public struct GoogleFirestoreAdminV1BackupSchedule: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dailyRecurrence")
        public var dailyRecurrence: JSON?
        public var name: String?
        public var retention: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("weeklyRecurrence")
        public var weeklyRecurrence: Google.Firestore.GoogleFirestoreAdminV1WeeklyRecurrence?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dailyRecurrence: JSON? = nil,
            name: String? = nil,
            retention: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            weeklyRecurrence: Google.Firestore.GoogleFirestoreAdminV1WeeklyRecurrence? = nil
        ) {
            self.createTime = createTime
            self.dailyRecurrence = dailyRecurrence
            self.name = name
            self.retention = retention
            self.updateTime = updateTime
            self.weeklyRecurrence = weeklyRecurrence
        }
    }
}
