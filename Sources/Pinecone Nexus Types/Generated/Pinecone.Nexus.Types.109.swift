public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorOutput: Hashable, Sendable, JSON.Coded {
        public var error: String

        public init(error: String) {
            self.error = error
        }
    }
}
