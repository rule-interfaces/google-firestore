import Coder_Macros
public import Form
public import Form_Macros
public import Google_Firestore_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleFirestoreContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            var backups: GoogleFirestoreContracts.API.Projects.Locations.Backups { get }
            func get(
                projectId: String,
                locationId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Locations.Request.GetQuery
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.Location
            func list(projectId: String, _ query: GoogleFirestoreContracts.API.Projects.Locations.Request.ListQuery) async throws(Google.Firestore.Failure) -> Google.Firestore.ListLocationsResponse
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Locations: HTTP.Interface {}

extension GoogleFirestoreContracts.API.Projects.Locations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Locations.Request.GetQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Locations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Locations.Request.ListQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Locations {
    public enum Request {}
}

extension GoogleFirestoreContracts.API.Projects.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("extraLocationTypes")
        public var extraLocationTypes: [String]?
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(extraLocationTypes: [String]? = nil, filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.extraLocationTypes = extraLocationTypes
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}
