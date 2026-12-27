import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1SearchConfig: Hashable, Sendable, JSON.Coded {
        @Named("geoSpec")
        public var geoSpec: Google.Firestore.GoogleFirestoreAdminV1SearchGeoSpec?
        @Named("textSpec")
        public var textSpec: Google.Firestore.GoogleFirestoreAdminV1SearchTextSpec?

        public init(geoSpec: Google.Firestore.GoogleFirestoreAdminV1SearchGeoSpec? = nil, textSpec: Google.Firestore.GoogleFirestoreAdminV1SearchTextSpec? = nil) {
            self.geoSpec = geoSpec
            self.textSpec = textSpec
        }
    }
}
