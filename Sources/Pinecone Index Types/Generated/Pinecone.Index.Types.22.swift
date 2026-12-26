public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDocumentsResult: Hashable, Sendable, JSON.Coded {
        public var matchedRecords: Int32?
        public var usage: Pinecone.Index.DocumentWriteUsage?

        public init(matchedRecords: Int32? = nil, usage: Pinecone.Index.DocumentWriteUsage? = nil) {
            self.matchedRecords = matchedRecords
            self.usage = usage
        }
    }
}
