public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadCapacityResponse: Hashable, Sendable, JSON.Coded {
        public var mode: String
        public var status: Pinecone.ReadCapacityStatus
        public var dedicated: Pinecone.ReadCapacityDedicatedConfigResponse?

        public init(mode: String, status: Pinecone.ReadCapacityStatus, dedicated: Pinecone.ReadCapacityDedicatedConfigResponse? = nil) {
            self.mode = mode
            self.status = status
            self.dedicated = dedicated
        }
    }
}
