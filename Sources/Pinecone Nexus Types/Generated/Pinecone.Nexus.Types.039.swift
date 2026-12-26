public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedTaskFile: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool
        public var path: String?

        public init(deleted: Bool, path: String? = nil) {
            self.deleted = deleted
            self.path = path
        }
    }
}
