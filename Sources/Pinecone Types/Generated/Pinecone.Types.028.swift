public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct APIKeyWithSecret: Hashable, Sendable, JSON.Coded {
        public var key: Pinecone.APIKey
        public var value: String

        public init(key: Pinecone.APIKey, value: String) {
            self.key = key
            self.value = value
        }
    }
}
