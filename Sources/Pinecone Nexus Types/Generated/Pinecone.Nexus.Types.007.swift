public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedConnector: Hashable, Sendable, JSON.Coded {
        public var deleted: String

        public init(deleted: String) {
            self.deleted = deleted
        }
    }
}
