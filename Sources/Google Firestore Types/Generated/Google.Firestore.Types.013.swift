import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1IndexField: Hashable, Sendable, JSON.Coded {
        @Named("arrayConfig")
        public var arrayConfig: Google.Firestore.GoogleFirestoreAdminV1IndexField.ArrayConfig?
        @Named("fieldPath")
        public var fieldPath: String?
        public var order: Google.Firestore.GoogleFirestoreAdminV1IndexField.Order?
        @Named("searchConfig")
        public var searchConfig: Google.Firestore.GoogleFirestoreAdminV1SearchConfig?
        @Named("vectorConfig")
        public var vectorConfig: Google.Firestore.GoogleFirestoreAdminV1VectorConfig?

        public init(
            arrayConfig: Google.Firestore.GoogleFirestoreAdminV1IndexField.ArrayConfig? = nil,
            fieldPath: String? = nil,
            order: Google.Firestore.GoogleFirestoreAdminV1IndexField.Order? = nil,
            searchConfig: Google.Firestore.GoogleFirestoreAdminV1SearchConfig? = nil,
            vectorConfig: Google.Firestore.GoogleFirestoreAdminV1VectorConfig? = nil
        ) {
            self.arrayConfig = arrayConfig
            self.fieldPath = fieldPath
            self.order = order
            self.searchConfig = searchConfig
            self.vectorConfig = vectorConfig
        }
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1IndexField.ArrayConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ARRAY_CONFIG_UNSPECIFIED": .arrayConfigUnspecified
            case "CONTAINS": .contains
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arrayConfigUnspecified: "ARRAY_CONFIG_UNSPECIFIED"
        case .contains: "CONTAINS"
        case .other(let value): value
        }
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1IndexField.Order {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ORDER_UNSPECIFIED": .orderUnspecified
            case "ASCENDING": .ascending
            case "DESCENDING": .descending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .orderUnspecified: "ORDER_UNSPECIFIED"
        case .ascending: "ASCENDING"
        case .descending: "DESCENDING"
        case .other(let value): value
        }
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1IndexField {
    public enum ArrayConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arrayConfigUnspecified
        case contains
        case other(String)
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1IndexField {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case orderUnspecified
        case ascending
        case descending
        case other(String)
    }
}
