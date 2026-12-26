public import Pinecone_Index_Types

extension Pinecone.Index.Path.Records {
    public struct Namespaces: Sendable {
        package let contract: PineconeIndexContracts.API
    }
}

extension Pinecone.Index.Path.Records {
    public var namespaces: Pinecone.Index.Path.Records.Namespaces { .init(contract: contract) }
}
