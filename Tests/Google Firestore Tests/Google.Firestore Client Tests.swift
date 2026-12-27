#if HTTPClient
    import Byte
    import Google_Firestore
    import Google_Firestore_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Google.Firestore Client Tests` {}

    extension `Google.Firestore Client Tests` {
        @Test
        func `a create is one request with its method, address, token and body`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"name":"projects/p/databases/d/documents/users/alice"}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let access = try IETF.RFC.`6750`.Bearer(token: "invented")
            let client = try Google.Firestore.client(access: access, over: network)

            let reply = try await Google.Firestore.Path(Google.Firestore.API(over: client)).project("p").database("d").collection("users")
                .create(.init(documentId: "alice"), .init(fields: ["name": .init(stringValue: "Alice")]))

            #expect(reply.name == "projects/p/databases/d/documents/users/alice")
            #expect(asked.withLock { $0.count } == 1)
            let request = try #require(asked.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.target.reference == "https://firestore.googleapis.com/v1/projects/p/databases/d/documents/users?documentId=alice")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer invented"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"fields":{"name":{"stringValue":"Alice"}}}"#
            )
        }

        @Test
        func `a query's reply is the list of its parts`() async throws {
            let network = HTTP.Client.answered { _ in
                HTTP.Router.Response(
                    status: .ok,
                    headers: [],
                    content: #"[{"document":{"name":"projects/p/databases/d/documents/users/alice"},"readTime":"2026-12-27T10:00:00Z"},{"done":true}]"#
                        .utf8.map(Byte.init(bitPattern:))
                )
            }
            let client = try Google.Firestore.client(access: try IETF.RFC.`6750`.Bearer(token: "invented"), over: network)

            let parts = try await Google.Firestore.Path(Google.Firestore.API(over: client)).project("p").database("d").documents
                .runQuery(structuredQuery: .init(from: [.init(collectionId: "users")]))

            #expect(parts.count == 2)
            #expect(parts.first?.document?.name == "projects/p/databases/d/documents/users/alice")
            #expect(parts.last?.done == true)
        }
    }
#endif
