public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchDocumentsResult: Hashable, Sendable, JSON.Coded {
        public var matches: [Pinecone.Index.DocumentSearchMatch]
        public var namespace: String
        public var usage: Pinecone.Index.DocumentSearchUsage

        public init(matches: [Pinecone.Index.DocumentSearchMatch], namespace: String, usage: Pinecone.Index.DocumentSearchUsage) {
            self.matches = matches
            self.namespace = namespace
            self.usage = usage
        }
    }
}
