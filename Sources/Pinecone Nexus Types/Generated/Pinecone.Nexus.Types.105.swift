public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProfileEmptyOutput: Hashable, Sendable, JSON.Coded {
        public var state: String
        public var reason: String

        public init(state: String, reason: String) {
            self.state = state
            self.reason = reason
        }
    }
}
