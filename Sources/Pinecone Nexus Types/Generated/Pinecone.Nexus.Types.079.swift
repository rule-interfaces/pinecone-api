public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryTraceEvent: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var queryId: String?
        public var traceRef: String?

        public init(type: String? = nil, queryId: String? = nil, traceRef: String? = nil) {
            self.type = type
            self.queryId = queryId
            self.traceRef = traceRef
        }
    }
}
