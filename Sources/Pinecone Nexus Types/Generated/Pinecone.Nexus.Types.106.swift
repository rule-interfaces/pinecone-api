public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StateFailedOutput: Hashable, Sendable, JSON.Coded {
        public var state: String
        public var error: String

        public init(state: String, error: String) {
            self.state = state
            self.error = error
        }
    }
}
