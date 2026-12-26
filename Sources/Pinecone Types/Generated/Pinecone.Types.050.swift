public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RerankResult: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var data: [Pinecone.RankedDocument]
        public var usage: Pinecone.RerankResult.Usage

        public init(model: String, data: [Pinecone.RankedDocument], usage: Pinecone.RerankResult.Usage) {
            self.model = model
            self.data = data
            self.usage = usage
        }
    }
}

extension Pinecone.RerankResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var rerankUnits: Int32

        public init(rerankUnits: Int32) {
            self.rerankUnits = rerankUnits
        }
    }
}
