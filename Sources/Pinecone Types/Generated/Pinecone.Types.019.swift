public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateIndexFromBackupResponse: Hashable, Sendable, JSON.Coded {
        public var restoreJobId: String
        public var indexId: String

        public init(restoreJobId: String, indexId: String) {
            self.restoreJobId = restoreJobId
            self.indexId = indexId
        }
    }
}
