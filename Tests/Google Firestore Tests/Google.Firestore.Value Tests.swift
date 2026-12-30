import Google_Firestore
import Testing

@Suite struct `Google.Firestore.Value Tests` {

    static let kinds: [String] = [
        #"{"nullValue":"NULL_VALUE"}"#,
        #"{"booleanValue":true}"#,
        #"{"integerValue":"-9223372036854775808"}"#,
        #"{"doubleValue":1.5}"#,
        #"{"timestampValue":"2026-12-27T10:00:00.5Z"}"#,
        #"{"stringValue":"a"}"#,
        #"{"bytesValue":"SGVsbG8="}"#,
        #"{"referenceValue":"projects/p/databases/d/documents/users/alice"}"#,
        #"{"geoPointValue":{"latitude":1.5,"longitude":2.5}}"#,
        #"{"arrayValue":{"values":[{"stringValue":"a"},{"mapValue":{"fields":{"n":{"integerValue":"1"}}}}]}}"#,
        #"{"mapValue":{"fields":{"list":{"arrayValue":{"values":[{"booleanValue":false}]}}}}}"#,
    ]

    @Test(arguments: kinds)
    func `each kind of value is read and written as it was`(text: String) throws {
        let value = try Google.Firestore.Value(jsonString: text)
        let written = try Google.Firestore.Value.coder.json(value)
        #expect(try Google.Firestore.Value.coder.parse(json: written) == value)
        #expect(String(describing: written).isEmpty == false)
    }

    @Test
    func `a value within a list within a map keeps its place`() throws {
        let value = try Google.Firestore.Value(
            jsonString: #"{"mapValue":{"fields":{"list":{"arrayValue":{"values":[{"integerValue":"7"}]}}}}}"#
        )
        #expect(value.mapValue?.fields?["list"]?.arrayValue?.values?.first?.integerValue?.value == 7)
    }

    @Test
    func `a document with fields is made and read back`() throws {
        let document = try Google.Firestore.Document(fields: ["name": .init(stringValue: "Alice"), "age": .init(integerValue: .init(30))])
        let again = try Google.Firestore.Document.coder.parse(json: try Google.Firestore.Document.coder.json(document))
        #expect(again == document)
        #expect(again.fields?["age"]?.integerValue?.value == 30)
    }

    @Test
    func `an integer that does not fit is still read, without a value`() throws {
        let value = try Google.Firestore.Value(jsonString: #"{"integerValue":"many"}"#)
        #expect(value.integerValue?.text == "many")
        #expect(value.integerValue?.value == nil)
    }
}
