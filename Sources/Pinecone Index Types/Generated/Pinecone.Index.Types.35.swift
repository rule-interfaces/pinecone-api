import Coder_Macros
public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NamespaceSummary: Hashable, Sendable, JSON.Coded {
        @Named("vectorCount")
        public var vectorCount: Int64?

        public init(vectorCount: Int64? = nil) {
            self.vectorCount = vectorCount
        }
    }
}
