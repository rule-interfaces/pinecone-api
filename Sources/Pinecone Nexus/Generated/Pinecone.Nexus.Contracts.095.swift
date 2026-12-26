public import Byte
public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context.Knowledge.Read {
    public struct Item: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
        package let path: String
    }
}

extension Pinecone.Nexus.Path.Context.Knowledge.Read {
    public func callAsFunction(_ path: String) -> Pinecone.Nexus.Path.Context.Knowledge.Read.Item { .init(contract: contract, slug: slug, path: path) }
}

extension Pinecone.Nexus.Path.Context.Knowledge.Read.Item {
    public func get() async throws(Pinecone.Nexus.Failure) -> [Byte] { try await self.contract.contexts.knowledge.read.get(slug: self.slug, path: self.path) }
}
