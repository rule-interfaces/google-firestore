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

extension GoogleFirestoreContracts.API.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Backups: Backups.Interface, Sendable {
        public protocol Interface {
            func get(
                projectId: String,
                locationId: String,
                backupId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Locations.Backups.Request.GetQuery
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1Backup
            func delete(projectId: String, locationId: String, backupId: String) async throws(Google.Firestore.Failure)
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Locations.Backups.Request.ListQuery
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1ListBackupsResponse
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Locations.Backups: HTTP.Interface {}

extension GoogleFirestoreContracts.API.Projects.Locations.Backups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "backups"
        \.backupId
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Locations.Backups.Request.GetQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Locations.Backups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "backups"
        \.backupId
    }
}

extension GoogleFirestoreContracts.API.Projects.Locations.Backups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "backups"
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Locations.Backups.Request.ListQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Locations.Backups {
    public enum Request {}
}

extension GoogleFirestoreContracts.API.Projects.Locations.Backups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Locations.Backups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        public var fields: String?

        public init(filter: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.fields = fields
        }
    }
}
