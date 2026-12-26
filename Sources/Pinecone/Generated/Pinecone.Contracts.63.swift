public import Coder
public import IETF_RFC_9562
public import Pinecone_Types

extension Pinecone.Path.Prometheus.Project {
    public struct Metrics: Sendable {
        package let contract: PineconeContracts.API
        package let projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Pinecone.Path.Prometheus.Project {
    public var metrics: Pinecone.Path.Prometheus.Project.Metrics { .init(contract: contract, projectId: projectId) }
}
