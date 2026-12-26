public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperationList: Hashable, Sendable, JSON.Coded {
        public var operations: [Pinecone.Assistant.OperationModel]?
        public var pagination: Pinecone.Assistant.PaginationResponse?

        public init(operations: [Pinecone.Assistant.OperationModel]? = nil, pagination: Pinecone.Assistant.PaginationResponse? = nil) {
            self.operations = operations
            self.pagination = pagination
        }
    }
}
