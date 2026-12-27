public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleFirestoreContracts.API.Projects.Databases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CollectionGroups: CollectionGroups.Interface, Sendable {
        public protocol Interface {
            var fields: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields { get }
            var indexes: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes { get }
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups: HTTP.Interface {}
