public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PineconeContracts.API.Prometheus {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var metrics: PineconeContracts.API.Prometheus.Projects.Metrics { get }
        }
    }
}

extension PineconeContracts.API.Prometheus.Projects: HTTP.Interface {}
