public import Pinecone_Assistant_Types

extension Pinecone.Assistant {
    public struct Path: Sendable {
        package let contract: PineconeAssistantContracts.API

        public init(_ api: PineconeAssistantContracts.API) { contract = api }
    }
}
