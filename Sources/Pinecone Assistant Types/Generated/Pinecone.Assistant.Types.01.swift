public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFilesResult: Hashable, Sendable, JSON.Coded {
        public var files: [Pinecone.Assistant.AssistantFileModel]?
        public var pagination: Pinecone.Assistant.PaginationResponse?

        public init(files: [Pinecone.Assistant.AssistantFileModel]? = nil, pagination: Pinecone.Assistant.PaginationResponse? = nil) {
            self.files = files
            self.pagination = pagination
        }
    }
}
