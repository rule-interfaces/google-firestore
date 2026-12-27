public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleFirestoreContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var databases: GoogleFirestoreContracts.API.Projects.Databases { get }
            var locations: GoogleFirestoreContracts.API.Projects.Locations { get }
        }
    }
}

extension GoogleFirestoreContracts.API.Projects: HTTP.Interface {}
