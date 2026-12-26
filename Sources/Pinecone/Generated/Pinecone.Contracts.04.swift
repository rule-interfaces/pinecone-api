public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pinecone_Types

extension PineconeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Indexes: Indexes.Interface, Sendable {
        public protocol Interface {
            var backups: PineconeContracts.API.Indexes.Backups { get }
            var backupSchedules: PineconeContracts.API.Indexes.BackupSchedules { get }
            var createForModel: PineconeContracts.API.Indexes.CreateForModel { get }
            func list() async throws(Pinecone.Failure) -> Pinecone.IndexList
            func create(_ request: PineconeContracts.API.Indexes.Request.Create) async throws(Pinecone.Failure) -> Pinecone.IndexModel
            func get(indexName: String) async throws(Pinecone.Failure) -> Pinecone.IndexModel
            func update(indexName: String, _ request: PineconeContracts.API.Indexes.Request.Update) async throws(Pinecone.Failure) -> Pinecone.IndexModel
            func delete(indexName: String) async throws(Pinecone.Failure)
            func convert(indexName: String, _ request: PineconeContracts.API.Indexes.Request.Convert) async throws(Pinecone.Failure) -> Pinecone.ConvertIndexResult
        }
    }
}

extension PineconeContracts.API.Indexes: HTTP.Interface {}

extension PineconeContracts.API.Indexes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
    }
}

extension PineconeContracts.API.Indexes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "indexes"
        HTTP.Body.json(PineconeContracts.API.Indexes.Request.Create.self)
    }
}

extension PineconeContracts.API.Indexes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexName
    }
}

extension PineconeContracts.API.Indexes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "indexes"
        \.indexName
        HTTP.Body.json(PineconeContracts.API.Indexes.Request.Update.self)
    }
}

extension PineconeContracts.API.Indexes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "indexes"
        \.indexName
    }
}

extension PineconeContracts.API.Indexes.Convert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "indexes"
        \.indexName
        "convert"
        HTTP.Body.json(PineconeContracts.API.Indexes.Request.Convert.self)
    }
}

extension PineconeContracts.API.Indexes {
    public enum Request {}
}

extension PineconeContracts.API.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var schema: Pinecone.CreateIndexSchema
        public var name: String?
        public var deployment: Pinecone.IndexDeploymentRequest?
        public var cmekId: String?
        public var readCapacity: Pinecone.ReadCapacity?
        public var tags: [String: String]?
        public var deletionProtection: String?

        public init(
            schema: Pinecone.CreateIndexSchema,
            name: String? = nil,
            deployment: Pinecone.IndexDeploymentRequest? = nil,
            cmekId: String? = nil,
            readCapacity: Pinecone.ReadCapacity? = nil,
            tags: [String: String]? = nil,
            deletionProtection: String? = nil
        ) {
            self.schema = schema
            self.name = name
            self.deployment = deployment
            self.cmekId = cmekId
            self.readCapacity = readCapacity
            self.tags = tags
            self.deletionProtection = deletionProtection
        }
    }
}

extension PineconeContracts.API.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var deployment: Pinecone.PatchIndexDeploymentRequest?
        public var schema: Pinecone.PatchIndexSchema?
        public var readCapacity: Pinecone.ReadCapacityPatch?
        public var tags: [String: String]?
        public var deletionProtection: String?

        public init(
            deployment: Pinecone.PatchIndexDeploymentRequest? = nil,
            schema: Pinecone.PatchIndexSchema? = nil,
            readCapacity: Pinecone.ReadCapacityPatch? = nil,
            tags: [String: String]? = nil,
            deletionProtection: String? = nil
        ) {
            self.deployment = deployment
            self.schema = schema
            self.readCapacity = readCapacity
            self.tags = tags
            self.deletionProtection = deletionProtection
        }
    }
}

extension PineconeContracts.API.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Convert: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var schema: Pinecone.CreateIndexSchema
        public var errorMode: Pinecone.ConversionErrorMode?
        public var tags: [String: String]?
        public var deletionProtection: String?
        public var readCapacity: Pinecone.ReadCapacity?

        public init(
            name: String,
            schema: Pinecone.CreateIndexSchema,
            errorMode: Pinecone.ConversionErrorMode? = nil,
            tags: [String: String]? = nil,
            deletionProtection: String? = nil,
            readCapacity: Pinecone.ReadCapacity? = nil
        ) {
            self.name = name
            self.schema = schema
            self.errorMode = errorMode
            self.tags = tags
            self.deletionProtection = deletionProtection
            self.readCapacity = readCapacity
        }
    }
}
