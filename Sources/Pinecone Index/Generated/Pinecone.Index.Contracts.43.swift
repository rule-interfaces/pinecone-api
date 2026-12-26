public import Pinecone_Index_Types

extension Pinecone.Index.Path.Namespace {
    public struct Documents: Sendable {
        package let contract: PineconeIndexContracts.API
        package let namespace: String
    }
}

extension Pinecone.Index.Path.Namespace {
    public var documents: Pinecone.Index.Path.Namespace.Documents { .init(contract: contract, namespace: namespace) }
}
