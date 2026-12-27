public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleFirestoreContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var projects: GoogleFirestoreContracts.API.Projects { get }
        }
    }
}

extension GoogleFirestoreContracts.API: HTTP.Interface {}
