public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadCapacityStatus: Hashable, Sendable, JSON.Coded {
        public var state: String
        public var currentReplicas: Int32?
        public var currentShards: Int32?
        public var errorMessage: String?

        public init(state: String, currentReplicas: Int32? = nil, currentShards: Int32? = nil, errorMessage: String? = nil) {
            self.state = state
            self.currentReplicas = currentReplicas
            self.currentShards = currentShards
            self.errorMessage = errorMessage
        }
    }
}
