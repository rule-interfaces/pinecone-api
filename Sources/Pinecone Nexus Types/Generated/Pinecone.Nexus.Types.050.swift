public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryComparisonMember: Hashable, Sendable, JSON.Coded {
        public var workflow: String?
        public var queryId: String?
        public var model: String?

        public init(workflow: String? = nil, queryId: String? = nil, model: String? = nil) {
            self.workflow = workflow
            self.queryId = queryId
            self.model = model
        }
    }
}
