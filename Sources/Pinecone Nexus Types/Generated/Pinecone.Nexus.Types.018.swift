public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceMetadata: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var metadata: JSON
        public var customer: JSON
        public var overriddenNative: [String]
        public var generation: Int64
        public var reconcile: Pinecone.Nexus.SourceMetadata.Reconcile
        public var native: JSON?

        public init(path: String, metadata: JSON, customer: JSON, overriddenNative: [String], generation: Int64, reconcile: Pinecone.Nexus.SourceMetadata.Reconcile, native: JSON? = nil) {
            self.path = path
            self.metadata = metadata
            self.customer = customer
            self.overriddenNative = overriddenNative
            self.generation = generation
            self.reconcile = reconcile
            self.native = native
        }
    }
}

extension Pinecone.Nexus.SourceMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reconcile: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var generation: Int64

        public init(status: String, generation: Int64) {
            self.status = status
            self.generation = generation
        }
    }
}
