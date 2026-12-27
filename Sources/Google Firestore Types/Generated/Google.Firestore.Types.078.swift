public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
        public var direction: Google.Firestore.Order.Direction?
        public var field: Google.Firestore.FieldReference?

        public init(direction: Google.Firestore.Order.Direction? = nil, field: Google.Firestore.FieldReference? = nil) {
            self.direction = direction
            self.field = field
        }
    }
}

extension Google.Firestore.Order.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DIRECTION_UNSPECIFIED": .directionUnspecified
            case "ASCENDING": .ascending
            case "DESCENDING": .descending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .directionUnspecified: "DIRECTION_UNSPECIFIED"
        case .ascending: "ASCENDING"
        case .descending: "DESCENDING"
        case .other(let value): value
        }
    }
}

extension Google.Firestore.Order {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case directionUnspecified
        case ascending
        case descending
        case other(String)
    }
}
