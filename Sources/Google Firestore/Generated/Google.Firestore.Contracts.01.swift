public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_Firestore_Types
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleFirestoreContracts.API.Projects.Databases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BackupSchedules: BackupSchedules.Interface, Sendable {
        public protocol Interface {
            func list(
                projectId: String,
                databaseId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request.ListQuery
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1ListBackupSchedulesResponse
            func create(
                projectId: String,
                databaseId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request.CreateQuery,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request.Create
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1BackupSchedule
            func get(
                projectId: String,
                databaseId: String,
                backupScheduleId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request.GetQuery
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1BackupSchedule
            func update(
                projectId: String,
                databaseId: String,
                backupScheduleId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request.UpdateQuery,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request.Update
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1BackupSchedule
            func delete(projectId: String, databaseId: String, backupScheduleId: String) async throws(Google.Firestore.Failure)
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules: HTTP.Interface {}

extension GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "backupSchedules"
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request.ListQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "backupSchedules"
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request.CreateQuery.self)
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request.Create.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "backupSchedules"
        \.backupScheduleId
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request.GetQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "backupSchedules"
        \.backupScheduleId
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request.Update.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "backupSchedules"
        \.backupScheduleId
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules {
    public enum Request {}
}

extension GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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

extension GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.updateMask = updateMask
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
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
