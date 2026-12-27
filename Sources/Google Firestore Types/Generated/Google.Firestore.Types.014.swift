import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1SearchIndexOptions: Hashable, Sendable, JSON.Coded {
        @Named("textLanguage")
        public var textLanguage: String?
        @Named("textLanguageOverrideFieldPath")
        public var textLanguageOverrideFieldPath: String?

        public init(textLanguage: String? = nil, textLanguageOverrideFieldPath: String? = nil) {
            self.textLanguage = textLanguage
            self.textLanguageOverrideFieldPath = textLanguageOverrideFieldPath
        }
    }
}
