public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Pinecone_Types

extension PineconeContracts.API.Prometheus.Projects.Metrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Discover: Discover.Interface, Sendable {
        public protocol Interface {
            func list(projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Pinecone.Failure) -> [PineconeContracts.API.Prometheus.Projects.Metrics.Discover.Reply.List]
        }
    }
}

extension PineconeContracts.API.Prometheus.Projects.Metrics.Discover: HTTP.Interface {}

extension PineconeContracts.API.Prometheus.Projects.Metrics.Discover.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "prometheus/projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "metrics/discover"
    }
}

extension PineconeContracts.API.Prometheus.Projects.Metrics.Discover {
    public enum Reply {}
}

extension PineconeContracts.API.Prometheus.Projects.Metrics.Discover.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var targets: [String]
        public var labels: [String: String]?

        public init(targets: [String], labels: [String: String]? = nil) {
            self.targets = targets
            self.labels = labels
        }
    }
}
