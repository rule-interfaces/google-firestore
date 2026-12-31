import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldTransform: Hashable, Sendable, JSON.Coded {
        @Named("appendMissingElements")
        public var appendMissingElements: Google.Firestore.ArrayValue?
        @Named("fieldPath")
        public var fieldPath: String?
        public var increment: Google.Firestore.Value?
        public var maximum: Google.Firestore.Value?
        public var minimum: Google.Firestore.Value?
        @Named("removeAllFromArray")
        public var removeAllFromArray: Google.Firestore.ArrayValue?
        @Named("setToServerValue")
        public var setToServerValue: Google.Firestore.FieldTransform.SetToServerValue?

        @inline(never)
        public init(
            appendMissingElements: Google.Firestore.ArrayValue? = nil,
            fieldPath: String? = nil,
            increment: Google.Firestore.Value? = nil,
            maximum: Google.Firestore.Value? = nil,
            minimum: Google.Firestore.Value? = nil,
            removeAllFromArray: Google.Firestore.ArrayValue? = nil,
            setToServerValue: Google.Firestore.FieldTransform.SetToServerValue? = nil
        ) {
            self.appendMissingElements = appendMissingElements
            self.fieldPath = fieldPath
            self.increment = increment
            self.maximum = maximum
            self.minimum = minimum
            self.removeAllFromArray = removeAllFromArray
            self.setToServerValue = setToServerValue
        }
    }
}

extension Google.Firestore.FieldTransform.SetToServerValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SERVER_VALUE_UNSPECIFIED": .serverValueUnspecified
            case "REQUEST_TIME": .requestTime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serverValueUnspecified: "SERVER_VALUE_UNSPECIFIED"
        case .requestTime: "REQUEST_TIME"
        case .other(let value): value
        }
    }
}

extension Google.Firestore.FieldTransform {
    public enum SetToServerValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serverValueUnspecified
        case requestTime
        case other(String)
    }
}
