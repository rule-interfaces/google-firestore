public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnaryFilter: Hashable, Sendable, JSON.Coded {
        public var field: Google.Firestore.FieldReference?
        public var op: Google.Firestore.UnaryFilter.Op?

        public init(field: Google.Firestore.FieldReference? = nil, op: Google.Firestore.UnaryFilter.Op? = nil) {
            self.field = field
            self.op = op
        }
    }
}

extension Google.Firestore.UnaryFilter.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPERATOR_UNSPECIFIED": .operatorUnspecified
            case "IS_NAN": .isNan
            case "IS_NULL": .isNull
            case "IS_NOT_NAN": .isNotNan
            case "IS_NOT_NULL": .isNotNull
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .operatorUnspecified: "OPERATOR_UNSPECIFIED"
        case .isNan: "IS_NAN"
        case .isNull: "IS_NULL"
        case .isNotNan: "IS_NOT_NAN"
        case .isNotNull: "IS_NOT_NULL"
        case .other(let value): value
        }
    }
}

extension Google.Firestore.UnaryFilter {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case operatorUnspecified
        case isNan
        case isNull
        case isNotNan
        case isNotNull
        case other(String)
    }
}
