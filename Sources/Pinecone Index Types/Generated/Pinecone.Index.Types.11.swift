import Coder_Macros
public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateResponse: Hashable, Sendable, JSON.Coded {
        @Named("matchedRecords")
        public var matchedRecords: Int32?

        public init(matchedRecords: Int32? = nil) {
            self.matchedRecords = matchedRecords
        }
    }
}
