public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldFilter: Hashable, Sendable, JSON.Coded {
        public var field: Google.Firestore.FieldReference?
        public var op: Google.Firestore.FieldFilter.Op?
        public var value: Google.Firestore.Value?

        public init(field: Google.Firestore.FieldReference? = nil, op: Google.Firestore.FieldFilter.Op? = nil, value: Google.Firestore.Value? = nil) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Google.Firestore.FieldFilter.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPERATOR_UNSPECIFIED": .operatorUnspecified
            case "LESS_THAN": .lessThan
            case "LESS_THAN_OR_EQUAL": .lessThanOrEqual
            case "GREATER_THAN": .greaterThan
            case "GREATER_THAN_OR_EQUAL": .greaterThanOrEqual
            case "EQUAL": .equal
            case "NOT_EQUAL": .notEqual
            case "ARRAY_CONTAINS": .arrayContains
            case "IN": .`in`
            case "ARRAY_CONTAINS_ANY": .arrayContainsAny
            case "NOT_IN": .notIn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .operatorUnspecified: "OPERATOR_UNSPECIFIED"
        case .lessThan: "LESS_THAN"
        case .lessThanOrEqual: "LESS_THAN_OR_EQUAL"
        case .greaterThan: "GREATER_THAN"
        case .greaterThanOrEqual: "GREATER_THAN_OR_EQUAL"
        case .equal: "EQUAL"
        case .notEqual: "NOT_EQUAL"
        case .arrayContains: "ARRAY_CONTAINS"
        case .`in`: "IN"
        case .arrayContainsAny: "ARRAY_CONTAINS_ANY"
        case .notIn: "NOT_IN"
        case .other(let value): value
        }
    }
}

extension Google.Firestore.FieldFilter {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case operatorUnspecified
        case lessThan
        case lessThanOrEqual
        case greaterThan
        case greaterThanOrEqual
        case equal
        case notEqual
        case arrayContains
        case `in`
        case arrayContainsAny
        case notIn
        case other(String)
    }
}
