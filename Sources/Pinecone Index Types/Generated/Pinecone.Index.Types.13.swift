import Coder_Macros
public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertResponse: Hashable, Sendable, JSON.Coded {
        @Named("upsertedCount")
        public var upsertedCount: Int64?

        public init(upsertedCount: Int64? = nil) {
            self.upsertedCount = upsertedCount
        }
    }
}
