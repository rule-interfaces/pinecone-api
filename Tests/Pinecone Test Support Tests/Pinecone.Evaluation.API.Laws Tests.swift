import HTTP_Router
import HTTP_Router_Interface
import Pinecone_Evaluation
import Pinecone_Test_Support
import Testing

@Suite struct `Pinecone.Evaluation.API.Laws Tests` {}

extension `Pinecone.Evaluation.API.Laws Tests` {
    @Test
    func `a call of an evaluation is read back`() throws {
        let call = Pinecone.Evaluation.API.Call.evaluation(.metrics(.alignment(.create(.init(.init(question: "q", answer: "a", groundTruthAnswer: "a"))))))

        #expect(try Pinecone.Evaluation.API.Laws.reads(call))
    }
}
