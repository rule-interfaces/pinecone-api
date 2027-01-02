import HTTP_Router
import HTTP_Router_Interface
import Pinecone_Nexus
import Pinecone_Test_Support
import Testing

@Suite struct `Pinecone.Nexus.API.Laws Tests` {}

extension `Pinecone.Nexus.API.Laws Tests` {
    @Test
    func `a call of nexus is read back`() throws {
        let call = Pinecone.Nexus.API.Call.sessions(.get(.init(id: "s1")))

        #expect(try Pinecone.Nexus.API.Laws.reads(call))
    }
}
