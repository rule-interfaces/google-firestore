import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1SearchGeoSpec: Hashable, Sendable, JSON.Coded {
        @Named("geoJsonIndexingDisabled")
        public var geoJsonIndexingDisabled: Bool?

        public init(geoJsonIndexingDisabled: Bool? = nil) {
            self.geoJsonIndexingDisabled = geoJsonIndexingDisabled
        }
    }
}
