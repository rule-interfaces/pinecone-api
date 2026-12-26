#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Pinecone_HTTP_Client
    import Pinecone_Index
    import Synchronization
    import Testing

    @Suite struct `Pinecone Tests` {}

    extension `Pinecone Tests` {
        private static func sent() async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"upsertedCount":1}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Pinecone.client(at: Pinecone.origin(of: "movies-abc.svc.pinecone.io"), key: "key", over: network)
            _ = try await Pinecone.Index.Path(Pinecone.Index.API(over: client)).vectors.upsert.create(vectors: [.init(id: "a", values: [0.5])])
            return try #require(asked.withLock { $0.first })
        }

        @Test
        func `the client sends a whole request to the host of the index, with the key and the version`() async throws {
            let request = try await Self.sent()

            #expect(request.method == .post)
            #expect(request.target.reference == "https://movies-abc.svc.pinecone.io/vectors/upsert")
            #expect(request.headers[Pinecone.Key.field].map(\.text) == ["key"])
            #expect(request.headers[Pinecone.version.name].map(\.text) == ["2026-10"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"vectors":[{"id":"a","values":[0.5]}]}"#)
        }
    }
#endif
