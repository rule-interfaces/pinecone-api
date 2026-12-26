public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamChatCompletionChunkModel: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var choices: [Pinecone.Assistant.ChoiceChunkModel]?
        public var model: String?

        public init(id: String? = nil, choices: [Pinecone.Assistant.ChoiceChunkModel]? = nil, model: String? = nil) {
            self.id = id
            self.choices = choices
            self.model = model
        }
    }
}
