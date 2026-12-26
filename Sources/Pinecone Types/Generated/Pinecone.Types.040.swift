public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceAccountWithSecret: Hashable, Sendable, JSON.Coded {
        public var serviceAccount: Pinecone.ServiceAccount
        public var clientSecret: String

        public init(serviceAccount: Pinecone.ServiceAccount, clientSecret: String) {
            self.serviceAccount = serviceAccount
            self.clientSecret = clientSecret
        }
    }
}
