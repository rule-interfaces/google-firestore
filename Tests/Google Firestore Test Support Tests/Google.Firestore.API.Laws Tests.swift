import Google_Firestore
import Google_Firestore_Test_Support
import Testing

@Suite struct `Google.Firestore.API.Laws Tests` {}

extension `Google.Firestore.API.Laws Tests` {
    static let calls: [(call: Google.Firestore.API.Call, method: HTTP.Method, target: String)] = [
        (
            .projects(.databases(.documents(.beginTransaction(.init(projectId: "p", databaseId: "d", .init(), .init()))))),
            .post,
            "/v1/projects/p/databases/d/documents:beginTransaction"
        ),
        (.projects(.databases(.get(.init(projectId: "p", databaseId: "d", .init())))), .get, "/v1/projects/p/databases/d"),
        (.projects(.databases(.list(.init(projectId: "p", .init())))), .get, "/v1/projects/p/databases"),
        (
            .projects(.databases(.documents(.runQueryProjectIdDatabaseIdRequest(.init(projectId: "p", databaseId: "d", .init()))))),
            .post,
            "/v1/projects/p/databases/d/documents:runQuery"
        ),
    ]

    @Test(arguments: calls)
    func `a call type is named, sent to its address and read back through the public import`(
        call: Google.Firestore.API.Call,
        method: HTTP.Method,
        target: String
    ) throws {
        let request = try Google.Firestore.API.router.request(for: call)
        #expect(request.method == method)
        #expect(request.target.reference == target)
        #expect(try Google.Firestore.API.Laws.reads(call))
    }
}
