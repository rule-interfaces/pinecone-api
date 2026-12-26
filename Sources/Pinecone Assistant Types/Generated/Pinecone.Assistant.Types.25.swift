public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultiModalSnippetModel: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var content: [Pinecone.Assistant.MultiModalContentBlocksModel]
        public var score: Double
        public var reference: Pinecone.Assistant.TypedReferenceModel

        public init(type: String, content: [Pinecone.Assistant.MultiModalContentBlocksModel], score: Double, reference: Pinecone.Assistant.TypedReferenceModel) {
            self.type = type
            self.content = content
            self.score = score
            self.reference = reference
        }
    }
}
