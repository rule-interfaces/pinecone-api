#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Pinecone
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

        @Test
        func `the client sends a token as a bearer token to the control plane, with the version`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"incompatible_indexes":[],"indexes":[]}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Pinecone.client(at: Pinecone.origin(), token: "token", over: network)
            _ = try await Pinecone.Path(Pinecone.API(over: client)).indexes.list()
            let request = try #require(asked.withLock { $0.first })

            #expect(request.target.reference == "https://api.pinecone.io/indexes")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer token"])
            #expect(request.headers[Pinecone.Key.field].isEmpty)
            #expect(request.headers[Pinecone.version.name].map(\.text) == ["2026-10"])
        }

        @Test
        func `a region has its data plane at its own host`() throws {
            #expect(try Pinecone.origin(in: .us) == IETF.RFC.`3986`.URI("https://prod-1-data.ke.pinecone.io"))
            #expect(try Pinecone.origin(in: .eu) == IETF.RFC.`3986`.URI("https://prod-eu-data.ke.pinecone.io"))
        }
    }
#endif
