public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenResponse: Hashable, Sendable, JSON.Coded {
        public var accessToken: String
        public var tokenType: String
        public var expiresIn: Int64

        public init(accessToken: String, tokenType: String, expiresIn: Int64) {
            self.accessToken = accessToken
            self.tokenType = tokenType
            self.expiresIn = expiresIn
        }
    }
}
