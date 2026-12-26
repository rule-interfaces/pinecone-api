public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorOauthStart: Hashable, Sendable, JSON.Coded {
        public var authorizeUrl: String

        public init(authorizeUrl: String) {
            self.authorizeUrl = authorizeUrl
        }
    }
}
