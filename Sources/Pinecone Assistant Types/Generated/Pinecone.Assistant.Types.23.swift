public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferenceModel: Hashable, Sendable, JSON.Coded {
        public var file: Pinecone.Assistant.AssistantFileModel?
        public var pages: [Int64]?
        public var highlight: Pinecone.Assistant.HighlightModel?

        public init(file: Pinecone.Assistant.AssistantFileModel? = nil, pages: [Int64]? = nil, highlight: Pinecone.Assistant.HighlightModel? = nil) {
            self.file = file
            self.pages = pages
            self.highlight = highlight
        }
    }
}
