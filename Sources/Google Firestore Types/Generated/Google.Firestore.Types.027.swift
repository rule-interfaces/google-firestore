public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        @Named("arrayValue")
        public var arrayValue: Google.Firestore.ArrayValue?
        @Named("booleanValue")
        public var booleanValue: Bool?
        @Named("bytesValue")
        public var bytesValue: IETF.RFC.`4648`.Base64.Bytes?
        @Named("doubleValue")
        public var doubleValue: Double?
        @Named("fieldReferenceValue")
        public var fieldReferenceValue: String?
        @Named("functionValue")
        public var functionValue: Google.Firestore.Function?
        @Named("geoPointValue")
        public var geoPointValue: Google.Firestore.LatLng?
        @Named("integerValue")
        public var integerValue: Coder::Coder.Text<Int64>?
        @Named("mapValue")
        public var mapValue: Google.Firestore.MapValue?
        @Named("nullValue")
        public var nullValue: String?
        @Named("pipelineValue")
        public var pipelineValue: Google.Firestore.Pipeline?
        @Named("referenceValue")
        public var referenceValue: String?
        @Named("stringValue")
        public var stringValue: String?
        @Named("timestampValue")
        public var timestampValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("variableReferenceValue")
        public var variableReferenceValue: String?

        public init(
            arrayValue: Google.Firestore.ArrayValue? = nil,
            booleanValue: Bool? = nil,
            bytesValue: IETF.RFC.`4648`.Base64.Bytes? = nil,
            doubleValue: Double? = nil,
            fieldReferenceValue: String? = nil,
            functionValue: Google.Firestore.Function? = nil,
            geoPointValue: Google.Firestore.LatLng? = nil,
            integerValue: Coder::Coder.Text<Int64>? = nil,
            mapValue: Google.Firestore.MapValue? = nil,
            nullValue: String? = nil,
            pipelineValue: Google.Firestore.Pipeline? = nil,
            referenceValue: String? = nil,
            stringValue: String? = nil,
            timestampValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            variableReferenceValue: String? = nil
        ) {
            self.arrayValue = arrayValue
            self.booleanValue = booleanValue
            self.bytesValue = bytesValue
            self.doubleValue = doubleValue
            self.fieldReferenceValue = fieldReferenceValue
            self.functionValue = functionValue
            self.geoPointValue = geoPointValue
            self.integerValue = integerValue
            self.mapValue = mapValue
            self.nullValue = nullValue
            self.pipelineValue = pipelineValue
            self.referenceValue = referenceValue
            self.stringValue = stringValue
            self.timestampValue = timestampValue
            self.variableReferenceValue = variableReferenceValue
        }
    }
}
