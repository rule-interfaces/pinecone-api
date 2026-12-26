public import Coder
public import IETF_RFC_9562
public import Pinecone_Types

extension Pinecone.Path.Prometheus.Project.Metrics {
    public struct Discover: Sendable {
        package let contract: PineconeContracts.API
        package let projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Pinecone.Path.Prometheus.Project.Metrics {
    public var discover: Pinecone.Path.Prometheus.Project.Metrics.Discover { .init(contract: contract, projectId: projectId) }
}

extension Pinecone.Path.Prometheus.Project.Metrics.Discover {
    public func list() async throws(Pinecone.Failure) -> [PineconeContracts.API.Prometheus.Projects.Metrics.Discover.Reply.List] {
        try await self.contract.prometheus.projects.metrics.discover.list(projectId: self.projectId)
    }
}
