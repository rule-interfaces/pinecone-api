public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryCreatedEvent: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var queryId: String?
        public var sessionId: String?

        public init(type: String? = nil, queryId: String? = nil, sessionId: String? = nil) {
            self.type = type
            self.queryId = queryId
            self.sessionId = sessionId
        }
    }
}
