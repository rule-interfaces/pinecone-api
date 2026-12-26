public import Coder
public import IETF_RFC_9562
public import Pinecone_Types

extension Pinecone.Path.Prometheus {
    public struct Project: Sendable {
        package let contract: PineconeContracts.API
        package let projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Pinecone.Path.Prometheus {
    public func project(_ projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Pinecone.Path.Prometheus.Project { .init(contract: contract, projectId: projectId) }
}
