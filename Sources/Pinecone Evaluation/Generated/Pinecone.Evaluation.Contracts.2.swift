public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PineconeEvaluationContracts.API.Evaluation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            var alignment: PineconeEvaluationContracts.API.Evaluation.Metrics.Alignment { get }
        }
    }
}

extension PineconeEvaluationContracts.API.Evaluation.Metrics: HTTP.Interface {}
