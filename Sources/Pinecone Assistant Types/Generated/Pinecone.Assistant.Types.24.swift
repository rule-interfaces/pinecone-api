public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextSnippetModel: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var content: String
        public var score: Double
        public var reference: Pinecone.Assistant.TypedReferenceModel

        public init(type: String, content: String, score: Double, reference: Pinecone.Assistant.TypedReferenceModel) {
            self.type = type
            self.content = content
            self.score = score
            self.reference = reference
        }
    }
}
