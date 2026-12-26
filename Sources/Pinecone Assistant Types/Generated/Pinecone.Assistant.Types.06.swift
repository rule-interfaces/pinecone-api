public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionModel: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var choices: [Pinecone.Assistant.ChoiceModel]?
        public var model: String?
        public var usage: Pinecone.Assistant.UsageModel?

        public init(id: String? = nil, choices: [Pinecone.Assistant.ChoiceModel]? = nil, model: String? = nil, usage: Pinecone.Assistant.UsageModel? = nil) {
            self.id = id
            self.choices = choices
            self.model = model
            self.usage = usage
        }
    }
}
