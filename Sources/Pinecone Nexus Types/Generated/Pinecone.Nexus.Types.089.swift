public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroomInput: Hashable, Sendable, JSON.Coded {
        public var budget: Int64?
        public var groomTimeoutSeconds: Int64?
        public var models: [String]?

        public init(budget: Int64? = nil, groomTimeoutSeconds: Int64? = nil, models: [String]? = nil) {
            self.budget = budget
            self.groomTimeoutSeconds = groomTimeoutSeconds
            self.models = models
        }
    }
}
