import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindNearest: Hashable, Sendable, JSON.Coded {
        @Named("distanceMeasure")
        public var distanceMeasure: Google.Firestore.FindNearest.DistanceMeasure?
        @Named("distanceResultField")
        public var distanceResultField: String?
        @Named("distanceThreshold")
        public var distanceThreshold: Double?
        public var limit: Int32?
        @Named("queryVector")
        public var queryVector: Google.Firestore.Value?
        @Named("vectorField")
        public var vectorField: Google.Firestore.FieldReference?

        public init(
            distanceMeasure: Google.Firestore.FindNearest.DistanceMeasure? = nil,
            distanceResultField: String? = nil,
            distanceThreshold: Double? = nil,
            limit: Int32? = nil,
            queryVector: Google.Firestore.Value? = nil,
            vectorField: Google.Firestore.FieldReference? = nil
        ) {
            self.distanceMeasure = distanceMeasure
            self.distanceResultField = distanceResultField
            self.distanceThreshold = distanceThreshold
            self.limit = limit
            self.queryVector = queryVector
            self.vectorField = vectorField
        }
    }
}

extension Google.Firestore.FindNearest.DistanceMeasure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISTANCE_MEASURE_UNSPECIFIED": .distanceMeasureUnspecified
            case "EUCLIDEAN": .euclidean
            case "COSINE": .cosine
            case "DOT_PRODUCT": .dotProduct
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .distanceMeasureUnspecified: "DISTANCE_MEASURE_UNSPECIFIED"
        case .euclidean: "EUCLIDEAN"
        case .cosine: "COSINE"
        case .dotProduct: "DOT_PRODUCT"
        case .other(let value): value
        }
    }
}

extension Google.Firestore.FindNearest {
    public enum DistanceMeasure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case distanceMeasureUnspecified
        case euclidean
        case cosine
        case dotProduct
        case other(String)
    }
}
