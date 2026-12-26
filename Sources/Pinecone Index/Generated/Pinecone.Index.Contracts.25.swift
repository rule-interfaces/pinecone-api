public import Pinecone_Index_Types

extension Pinecone.Index.Path {
    public struct Bulk: Sendable {
        package let contract: PineconeIndexContracts.API
    }
}

extension Pinecone.Index.Path {
    public var bulk: Pinecone.Index.Path.Bulk { .init(contract: contract) }
}
