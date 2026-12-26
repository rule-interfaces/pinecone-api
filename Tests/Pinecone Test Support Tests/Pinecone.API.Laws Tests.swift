import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Pinecone
import Pinecone_Test_Support
import Testing

@Suite struct `Pinecone.API.Laws Tests` {}

extension `Pinecone.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Pinecone.API.Call = .indexes(.delete(.init(indexName: "movies")))
        let api = Pinecone.API(sending: { request in
            guard request.target.reference == "/indexes/movies" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .accepted, headers: [], content: nil)
        })

        #expect(try Pinecone.API.router.request(for: call).target.reference == "/indexes/movies")
        #expect(try Pinecone.API.Laws.reads(call))
        try await Pinecone.Path(api).index("movies").delete()
    }
}
