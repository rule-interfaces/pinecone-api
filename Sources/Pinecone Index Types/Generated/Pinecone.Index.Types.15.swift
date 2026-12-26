public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertDocumentsResult: Hashable, Sendable, JSON.Coded {
        public var upsertedCount: Int32
        public var usage: Pinecone.Index.DocumentWriteUsage?

        public init(upsertedCount: Int32, usage: Pinecone.Index.DocumentWriteUsage? = nil) {
            self.upsertedCount = upsertedCount
            self.usage = usage
        }
    }
}
