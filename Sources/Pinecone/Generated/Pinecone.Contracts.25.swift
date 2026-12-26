public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PineconeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Prometheus: Prometheus.Interface, Sendable {
        public protocol Interface {
            var projects: PineconeContracts.API.Prometheus.Projects { get }
        }
    }
}

extension PineconeContracts.API.Prometheus: HTTP.Interface {}
