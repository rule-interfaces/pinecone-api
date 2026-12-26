import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Pinecone
import Pinecone_Index
import Pinecone_Test_Support
import Testing

@Suite struct `Pinecone.API Tests` {}

extension `Pinecone.API Tests` {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func sorted(_ text: Swift.String) throws -> Swift.String {
        try JSON.parse(text).serialize(keys: .sorted)
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String) -> Pinecone.Path {
        Pinecone.Path(
            Pinecone.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `the example of a new index is read, written and sent`() throws {
        let example =
            #"{"deletion_protection":"enabled","deployment":{"cloud":"aws","deployment_type":"managed","region":"us-east-1"},"name":"movie-recommendations","schema":{"fields":{"your_vector":{"dimension":1536,"metric":"cosine","type":"dense_vector"}}}}"#
        let request = try Pinecone.API.Indexes.Request.Create.coder.parse(json: Self.json(example))

        #expect(try Pinecone.API.Indexes.Request.Create.coder.json(request).serialize(keys: .sorted) == Self.sorted(example))

        let call = Pinecone.API.Call.indexes(.create(.init(request)))
        let sent = try Pinecone.API.router.request(for: call)

        #expect(sent.method == .post)
        #expect(sent.target.reference == "/indexes")
        #expect(try Self.sorted(Self.text(sent.content)) == Self.sorted(example))
        #expect(try Pinecone.API.Laws.reads(call))
    }

    @Test
    func `the example of the reply that creates an index is read`() throws {
        let index = try Pinecone.IndexModel.coder.parse(
            json: Self.json(
                #"{"deletion_protection":"enabled","deployment":{"cloud":"aws","deployment_type":"managed","region":"us-east-1"},"host":"movie-recommendations-d12e6e6.svc.aped-4627-b74a.pinecone.io","name":"movie-recommendations","read_capacity":{"mode":"OnDemand","status":{"current_replicas":null,"current_shards":null,"state":"Ready"}},"schema":{"fields":{"your_vector":{"description":null,"dimension":1536,"metric":"cosine","type":"dense_vector"}}},"status":{"ready":false,"state":"Initializing"},"tags":null}"#
            )
        )

        #expect(index.name == "movie-recommendations")
        #expect(index.host == "movie-recommendations-d12e6e6.svc.aped-4627-b74a.pinecone.io")
    }

    @Test
    func `the example of a sparse embedding is read`() throws {
        let embeddings = try Pinecone.EmbeddingsList.coder.parse(
            json: Self.json(
                #"{"data":[{"sparse_indices":[1162934051,2591874016,3920414732],"sparse_tokens":["quick","brown","fox"],"sparse_values":[0.4921,0.3318,0.2794],"vector_type":"sparse"}],"model":"pinecone-sparse-english-v0","usage":{"total_tokens":11},"vector_type":"sparse"}"#
            )
        )

        #expect(embeddings.model == "pinecone-sparse-english-v0")
        #expect(embeddings.data.count == 1)
    }

    @Test(
        arguments: [
            (#"{"status":429,"error":{"code":"TOO_MANY_REQUESTS","message":"Slow down"}}"#, "TOO_MANY_REQUESTS", "Slow down"),
            (#"{"error":"access_denied","error_description":"Unauthorized"}"#, "access_denied", "Unauthorized"),
            (#"{"code":"workspace_not_found","message":"No such workspace"}"#, "workspace_not_found", "No such workspace"),
            ("Bad Gateway", nil, nil),
        ] as [(Swift.String, Swift.String?, Swift.String?)]
    )
    func `a refusal gives Pinecone's code and words`(body: Swift.String, code: Swift.String?, reason: Swift.String?) async {
        let pinecone = Self.answering(.badRequest, body)

        await #expect(throws: Pinecone.Failure.refused(.badRequest, code: code, reason: reason)) {
            _ = try await pinecone.indexes.list()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Pinecone.Failure.refused(.badRequest, code: "INVALID_ARGUMENT", reason: "no name")
        var response = HTTP.Router.Response(status: .ok)
        try Pinecone.Failure.refusal.serialize(failure, into: &response)

        #expect(try Pinecone.Failure.refusal.parse(&response) == failure)
    }

    @Test
    func `a call of an index is read back`() throws {
        let call = Pinecone.Index.API.Call.namespaces(.list(.init(.init())))

        #expect(try Pinecone.Index.API.router.request(for: call).target.reference == "/namespaces")
        #expect(try Pinecone.Index.API.Laws.reads(call))
    }
}
