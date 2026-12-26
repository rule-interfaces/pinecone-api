public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusErrorOutput: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var error: String

        public init(status: String, error: String) {
            self.status = status
            self.error = error
        }
    }
}
