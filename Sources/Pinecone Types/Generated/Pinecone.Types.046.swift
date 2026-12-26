public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAssistantsResult: Hashable, Sendable, JSON.Coded {
        public var assistants: [Pinecone.AssistantModel]?
        public var pagination: Pinecone.PaginationResponse?

        public init(assistants: [Pinecone.AssistantModel]? = nil, pagination: Pinecone.PaginationResponse? = nil) {
            self.assistants = assistants
            self.pagination = pagination
        }
    }
}
