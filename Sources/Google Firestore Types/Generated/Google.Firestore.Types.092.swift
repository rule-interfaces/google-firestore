public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompositeFilter: Hashable, Sendable, JSON.Coded {
        public var filters: [Google.Firestore.Filter]?
        public var op: Google.Firestore.CompositeFilter.Op?

        public init(filters: [Google.Firestore.Filter]? = nil, op: Google.Firestore.CompositeFilter.Op? = nil) {
            self.filters = filters
            self.op = op
        }
    }
}

extension Google.Firestore.CompositeFilter.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPERATOR_UNSPECIFIED": .operatorUnspecified
            case "AND": .and
            case "OR": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .operatorUnspecified: "OPERATOR_UNSPECIFIED"
        case .and: "AND"
        case .or: "OR"
        case .other(let value): value
        }
    }
}

extension Google.Firestore.CompositeFilter {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case operatorUnspecified
        case and
        case or
        case other(String)
    }
}
