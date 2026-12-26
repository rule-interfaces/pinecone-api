public import Pinecone_Nexus_Types

extension Pinecone.Nexus {
    public struct Path: Sendable {
        package let contract: PineconeNexusContracts.API

        public init(_ api: PineconeNexusContracts.API) { contract = api }
    }
}
