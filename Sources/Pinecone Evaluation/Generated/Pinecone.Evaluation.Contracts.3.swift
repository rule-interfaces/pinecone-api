public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PineconeEvaluationContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evaluation: Evaluation.Interface, Sendable {
        public protocol Interface {
            var metrics: PineconeEvaluationContracts.API.Evaluation.Metrics { get }
        }
    }
}

extension PineconeEvaluationContracts.API.Evaluation: HTTP.Interface {}
