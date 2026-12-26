public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceSpec: Hashable, Sendable, JSON.Coded {
        public var byoc: Pinecone.WorkspaceByocSpec

        public init(byoc: Pinecone.WorkspaceByocSpec) {
            self.byoc = byoc
        }
    }
}
