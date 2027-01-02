import HTTP_Router
import HTTP_Router_Interface
import Pinecone_Assistant
import Pinecone_Test_Support
import Testing

@Suite struct `Pinecone.Assistant.API.Laws Tests` {}

extension `Pinecone.Assistant.API.Laws Tests` {
    @Test
    func `a call of an assistant is read back`() throws {
        let call = Pinecone.Assistant.API.Call.operations(.get(.init(assistantName: "notes", operationId: "o1")))

        #expect(try Pinecone.Assistant.API.Laws.reads(call))
    }
}
