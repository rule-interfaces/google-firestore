public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_Firestore_Types
public import HTTP
import HTTP_Router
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
    public struct UserCreds: UserCreds.Interface, Sendable {
        public protocol Interface {
            func disable(
                projectId: String,
                databaseId: String,
                userCredId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.DisableQuery,
                _ request: JSON
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1UserCreds
            func enable(
                projectId: String,
                databaseId: String,
                userCredId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.EnableQuery,
                _ request: JSON
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1UserCreds
            func resetPassword(
                projectId: String,
                databaseId: String,
                userCredId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.ResetPasswordQuery,
                _ request: JSON
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1UserCreds
            func list(
                projectId: String,
                databaseId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.ListQuery
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1ListUserCredsResponse
            func create(
                projectId: String,
                databaseId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.CreateQuery,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.Create
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1UserCreds
            func get(
                projectId: String,
                databaseId: String,
                userCredId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.GetQuery
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1UserCreds
            func delete(projectId: String, databaseId: String, userCredId: String) async throws(Google.Firestore.Failure)
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.UserCreds: HTTP.Interface {}

extension GoogleFirestoreContracts.API.Projects.Databases.UserCreds.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "userCreds"
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.ListQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "userCreds"
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.CreateQuery.self)
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.Create.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "userCreds"
        \.userCredId
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.GetQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "userCreds"
        \.userCredId
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Disable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "userCreds"
        HTTP.Segment.Value<String>(ending: ":disable")
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.DisableQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Enable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "userCreds"
        HTTP.Segment.Value<String>(ending: ":enable")
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.EnableQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.UserCreds.ResetPassword: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "userCreds"
        HTTP.Segment.Value<String>(ending: ":resetPassword")
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.ResetPasswordQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.UserCreds {
    public enum Request {}
}

extension GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("userCredsId")
        public var userCredsId: String?
        public var fields: String?

        public init(userCredsId: String? = nil, fields: String? = nil) {
            self.userCredsId = userCredsId
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        @Named("resourceIdentity")
        public var resourceIdentity: Google.Firestore.GoogleFirestoreAdminV1ResourceIdentity?
        @Named("securePassword")
        public var securePassword: String?
        public var state: GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.Create.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            resourceIdentity: Google.Firestore.GoogleFirestoreAdminV1ResourceIdentity? = nil,
            securePassword: String? = nil,
            state: GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.Create.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.name = name
            self.resourceIdentity = resourceIdentity
            self.securePassword = securePassword
            self.state = state
            self.updateTime = updateTime
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DisableQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct EnableQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ResetPasswordQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case enabled
        case disabled
        case other(String)
    }
}
