import Coder_Macros
public import Form
public import Form_Macros
public import Google_Firestore_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension GoogleFirestoreContracts.API.Projects.Databases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func cancel(projectId: String, databaseId: String, operationId: String, _ request: JSON) async throws(Google.Firestore.Failure)
            func get(
                projectId: String,
                databaseId: String,
                operationId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Operations.Request.GetQuery
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation
            func delete(projectId: String, databaseId: String, operationId: String) async throws(Google.Firestore.Failure)
            func list(
                projectId: String,
                databaseId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Operations.Request.ListQuery
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningListOperationsResponse
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Operations: HTTP.Interface {}

extension GoogleFirestoreContracts.API.Projects.Databases.Operations.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "operations"
        HTTP.Segment.Value<String>(ending: ":cancel")
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Operations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "operations"
        \.operationId
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Operations.Request.GetQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Operations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "operations"
        \.operationId
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Operations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "operations"
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Operations.Request.ListQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Operations {
    public enum Request {}
}

extension GoogleFirestoreContracts.API.Projects.Databases.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("returnPartialSuccess")
        public var returnPartialSuccess: Bool?
        public var fields: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, returnPartialSuccess: Bool? = nil, fields: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.returnPartialSuccess = returnPartialSuccess
            self.fields = fields
        }
    }
}
