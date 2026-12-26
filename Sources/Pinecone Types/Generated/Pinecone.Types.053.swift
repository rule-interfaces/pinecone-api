public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceList: Hashable, Sendable, JSON.Coded {
        public var workspaces: [Pinecone.WorkspaceModel]
        public var pagination: Pinecone.PaginationResponse?

        public init(workspaces: [Pinecone.WorkspaceModel], pagination: Pinecone.PaginationResponse? = nil) {
            self.workspaces = workspaces
            self.pagination = pagination
        }
    }
}
