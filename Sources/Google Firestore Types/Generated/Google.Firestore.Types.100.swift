import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1SearchTextIndexSpec: Hashable, Sendable, JSON.Coded {
        @Named("indexType")
        public var indexType: Google.Firestore.GoogleFirestoreAdminV1SearchTextIndexSpec.IndexType?
        @Named("matchType")
        public var matchType: Google.Firestore.GoogleFirestoreAdminV1SearchTextIndexSpec.MatchType?

        public init(indexType: Google.Firestore.GoogleFirestoreAdminV1SearchTextIndexSpec.IndexType? = nil, matchType: Google.Firestore.GoogleFirestoreAdminV1SearchTextIndexSpec.MatchType? = nil) {
            self.indexType = indexType
            self.matchType = matchType
        }
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1SearchTextIndexSpec.IndexType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TEXT_INDEX_TYPE_UNSPECIFIED": .textIndexTypeUnspecified
            case "TOKENIZED": .tokenized
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .textIndexTypeUnspecified: "TEXT_INDEX_TYPE_UNSPECIFIED"
        case .tokenized: "TOKENIZED"
        case .other(let value): value
        }
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1SearchTextIndexSpec.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TEXT_MATCH_TYPE_UNSPECIFIED": .textMatchTypeUnspecified
            case "MATCH_GLOBALLY": .matchGlobally
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .textMatchTypeUnspecified: "TEXT_MATCH_TYPE_UNSPECIFIED"
        case .matchGlobally: "MATCH_GLOBALLY"
        case .other(let value): value
        }
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1SearchTextIndexSpec {
    public enum IndexType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case textIndexTypeUnspecified
        case tokenized
        case other(String)
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1SearchTextIndexSpec {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case textMatchTypeUnspecified
        case matchGlobally
        case other(String)
    }
}
