public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PineconeEvaluationContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var evaluation: PineconeEvaluationContracts.API.Evaluation { get }
        }
    }
}

extension PineconeEvaluationContracts.API: HTTP.Interface {}
