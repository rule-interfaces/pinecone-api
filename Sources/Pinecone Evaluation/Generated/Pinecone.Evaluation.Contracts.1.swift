public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pinecone_Evaluation_Types

extension PineconeEvaluationContracts.API.Evaluation.Metrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alignment: Alignment.Interface, Sendable {
        public protocol Interface {
            func create(_ request: PineconeEvaluationContracts.API.Evaluation.Metrics.Alignment.Request.Create) async throws(Pinecone.Evaluation.Failure) -> Pinecone.Evaluation.AlignmentResponse
        }
    }
}

extension PineconeEvaluationContracts.API.Evaluation.Metrics.Alignment: HTTP.Interface {}

extension PineconeEvaluationContracts.API.Evaluation.Metrics.Alignment.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "assistant/evaluation/metrics/alignment"
        HTTP.Body.json(PineconeEvaluationContracts.API.Evaluation.Metrics.Alignment.Request.Create.self)
    }
}

extension PineconeEvaluationContracts.API.Evaluation.Metrics.Alignment {
    public enum Request {}
}

extension PineconeEvaluationContracts.API.Evaluation.Metrics.Alignment.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var question: String
        public var answer: String
        public var groundTruthAnswer: String

        public init(question: String, answer: String, groundTruthAnswer: String) {
            self.question = question
            self.answer = answer
            self.groundTruthAnswer = groundTruthAnswer
        }
    }
}
