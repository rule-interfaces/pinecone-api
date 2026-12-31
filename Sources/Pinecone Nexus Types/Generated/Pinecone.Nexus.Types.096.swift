public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptimizeNoopOutput: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var reason: String
        public var candidateQueries: Int64
        public var problems: Int64

        public init(status: String, reason: String, candidateQueries: Int64, problems: Int64) {
            self.status = status
            self.reason = reason
            self.candidateQueries = candidateQueries
            self.problems = problems
        }
    }
}
