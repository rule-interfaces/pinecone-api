public import Pinecone_Types

extension Pinecone {
    public struct Path: Sendable {
        package let contract: PineconeContracts.API

        public init(_ api: PineconeContracts.API) { contract = api }
    }
}
