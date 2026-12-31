public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryTerminalEvent: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var queryId: String?
        public var error: String?

        public init(type: String? = nil, queryId: String? = nil, error: String? = nil) {
            self.type = type
            self.queryId = queryId
            self.error = error
        }
    }
}
