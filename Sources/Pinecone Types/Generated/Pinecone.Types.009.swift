public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexModel: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var host: String
        public var status: Pinecone.IndexModel.Status
        public var deployment: Pinecone.IndexDeployment
        public var schema: Pinecone.IndexSchema
        public var deletionProtection: String
        public var privateHost: String?
        public var readCapacity: Pinecone.ReadCapacityResponse?
        public var sourceCollection: String?
        public var sourceBackupId: String?
        public var cmekId: String?
        public var tags: [String: String]?

        public init(
            name: String,
            host: String,
            status: Pinecone.IndexModel.Status,
            deployment: Pinecone.IndexDeployment,
            schema: Pinecone.IndexSchema,
            deletionProtection: String,
            privateHost: String? = nil,
            readCapacity: Pinecone.ReadCapacityResponse? = nil,
            sourceCollection: String? = nil,
            sourceBackupId: String? = nil,
            cmekId: String? = nil,
            tags: [String: String]? = nil
        ) {
            self.name = name
            self.host = host
            self.status = status
            self.deployment = deployment
            self.schema = schema
            self.deletionProtection = deletionProtection
            self.privateHost = privateHost
            self.readCapacity = readCapacity
            self.sourceCollection = sourceCollection
            self.sourceBackupId = sourceBackupId
            self.cmekId = cmekId
            self.tags = tags
        }
    }
}

extension Pinecone.IndexModel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        public var ready: Bool
        public var state: String

        public init(ready: Bool, state: String) {
            self.ready = ready
            self.state = state
        }
    }
}
