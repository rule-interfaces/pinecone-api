public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteDocumentsResult: Hashable, Sendable, JSON.Coded {
        public var matchedRecords: Int32?

        public init(matchedRecords: Int32? = nil) {
            self.matchedRecords = matchedRecords
        }
    }
}
