public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackInput: Hashable, Sendable, JSON.Coded {
        public var includeTraces: Bool
        public var slug: String
        public var contextId: String

        public init(includeTraces: Bool, slug: String, contextId: String) {
            self.includeTraces = includeTraces
            self.slug = slug
            self.contextId = contextId
        }
    }
}
