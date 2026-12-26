public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchTurnFailedOutput: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var queryId: String
        public var error: String

        public init(status: String, queryId: String, error: String) {
            self.status = status
            self.queryId = queryId
            self.error = error
        }
    }
}
