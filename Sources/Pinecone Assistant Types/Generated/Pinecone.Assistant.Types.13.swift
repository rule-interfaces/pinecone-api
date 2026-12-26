public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChoiceModel: Hashable, Sendable, JSON.Coded {
        public var finishReason: String?
        public var index: Int64?
        public var message: Pinecone.Assistant.MessageModel?

        public init(finishReason: String? = nil, index: Int64? = nil, message: Pinecone.Assistant.MessageModel? = nil) {
            self.finishReason = finishReason
            self.index = index
            self.message = message
        }
    }
}
