public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PineconeContracts.API.Prometheus.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            var discover: PineconeContracts.API.Prometheus.Projects.Metrics.Discover { get }
        }
    }
}

extension PineconeContracts.API.Prometheus.Projects.Metrics: HTTP.Interface {}
