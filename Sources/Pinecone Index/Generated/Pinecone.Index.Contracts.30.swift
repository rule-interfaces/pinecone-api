public import Pinecone_Index_Types

extension Pinecone.Index.Path {
    public struct Vectors: Sendable {
        package let contract: PineconeIndexContracts.API
    }
}

extension Pinecone.Index.Path {
    public var vectors: Pinecone.Index.Path.Vectors { .init(contract: contract) }
}
