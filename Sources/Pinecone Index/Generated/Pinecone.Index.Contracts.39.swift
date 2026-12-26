public import Pinecone_Index_Types

extension Pinecone.Index.Path {
    public struct Records: Sendable {
        package let contract: PineconeIndexContracts.API
    }
}

extension Pinecone.Index.Path {
    public var records: Pinecone.Index.Path.Records { .init(contract: contract) }
}
