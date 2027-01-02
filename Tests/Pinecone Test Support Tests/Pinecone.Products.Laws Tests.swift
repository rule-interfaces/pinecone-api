import HTTP_Router
import HTTP_Router_Interface
import Pinecone_Assistant
import Pinecone_Evaluation
import Pinecone_Nexus
import Pinecone_Test_Support
import Testing

@Suite struct `Pinecone.Products.Laws Tests` {}

extension `Pinecone.Products.Laws Tests` {
    @Test
    func `a call of an assistant is read back`() throws {
        let call = Pinecone.Assistant.API.Call.operations(.get(.init(assistantName: "notes", operationId: "o1")))

        #expect(try Pinecone.Assistant.API.Laws.reads(call))
    }

    @Test
    func `a call of an evaluation is read back`() throws {
        let call = Pinecone.Evaluation.API.Call.evaluation(.metrics(.alignment(.create(.init(.init(question: "q", answer: "a", groundTruthAnswer: "a"))))))

        #expect(try Pinecone.Evaluation.API.Laws.reads(call))
    }

    @Test
    func `a call of nexus is read back`() throws {
        let call = Pinecone.Nexus.API.Call.sessions(.get(.init(id: "s1")))

        #expect(try Pinecone.Nexus.API.Laws.reads(call))
    }
}
