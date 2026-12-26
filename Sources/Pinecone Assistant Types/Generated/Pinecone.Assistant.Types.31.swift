public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarkdownReferenceModel: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var file: Pinecone.Assistant.AssistantFileModel

        public init(type: String, file: Pinecone.Assistant.AssistantFileModel) {
            self.type = type
            self.file = file
        }
    }
}
