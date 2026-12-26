public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListApiKeysResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Pinecone.APIKey]

        public init(data: [Pinecone.APIKey]) {
            self.data = data
        }
    }
}
