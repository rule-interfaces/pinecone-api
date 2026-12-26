public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocxReferenceModel: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var file: Pinecone.Assistant.AssistantFileModel
        public var pages: [Int64]

        public init(type: String, file: Pinecone.Assistant.AssistantFileModel, pages: [Int64]) {
            self.type = type
            self.file = file
            self.pages = pages
        }
    }
}
