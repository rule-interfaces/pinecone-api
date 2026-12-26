public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelInfoList: Hashable, Sendable, JSON.Coded {
        public var models: [Pinecone.ModelInfo]

        public init(models: [Pinecone.ModelInfo]) {
            self.models = models
        }
    }
}
