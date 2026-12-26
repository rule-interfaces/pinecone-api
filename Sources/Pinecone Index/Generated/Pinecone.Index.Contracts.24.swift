public import Pinecone_Index_Types

extension Pinecone.Index {
    public struct Path: Sendable {
        package let contract: PineconeIndexContracts.API

        public init(_ api: PineconeIndexContracts.API) { contract = api }
    }
}
