public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceByocSpec: Hashable, Sendable, JSON.Coded {
        public var environment: String

        public init(environment: String) {
            self.environment = environment
        }
    }
}
