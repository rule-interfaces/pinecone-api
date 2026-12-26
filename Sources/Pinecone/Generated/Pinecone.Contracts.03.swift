public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pinecone_Types

extension PineconeContracts.API.Indexes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreateForModel: CreateForModel.Interface, Sendable {
        public protocol Interface {
            func create(_ request: PineconeContracts.API.Indexes.CreateForModel.Request.Create) async throws(Pinecone.Failure) -> Pinecone.IndexModel
        }
    }
}

extension PineconeContracts.API.Indexes.CreateForModel: HTTP.Interface {}

extension PineconeContracts.API.Indexes.CreateForModel.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "indexes/create-for-model"
        HTTP.Body.json(PineconeContracts.API.Indexes.CreateForModel.Request.Create.self)
    }
}

extension PineconeContracts.API.Indexes.CreateForModel {
    public enum Request {}
}

extension PineconeContracts.API.Indexes.CreateForModel.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var cloud: String
        public var region: String
        public var embed: PineconeContracts.API.Indexes.CreateForModel.Request.Create.Embed
        public var deletionProtection: String?
        public var tags: [String: String]?
        public var schema: Pinecone.MetadataSchema?
        public var readCapacity: Pinecone.ReadCapacity?

        public init(
            name: String,
            cloud: String,
            region: String,
            embed: PineconeContracts.API.Indexes.CreateForModel.Request.Create.Embed,
            deletionProtection: String? = nil,
            tags: [String: String]? = nil,
            schema: Pinecone.MetadataSchema? = nil,
            readCapacity: Pinecone.ReadCapacity? = nil
        ) {
            self.name = name
            self.cloud = cloud
            self.region = region
            self.embed = embed
            self.deletionProtection = deletionProtection
            self.tags = tags
            self.schema = schema
            self.readCapacity = readCapacity
        }
    }
}

extension PineconeContracts.API.Indexes.CreateForModel.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embed: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var fieldMap: JSON
        public var metric: String?
        public var dimension: Int64?
        public var readParameters: JSON?
        public var writeParameters: JSON?

        public init(model: String, fieldMap: JSON, metric: String? = nil, dimension: Int64? = nil, readParameters: JSON? = nil, writeParameters: JSON? = nil) {
            self.model = model
            self.fieldMap = fieldMap
            self.metric = metric
            self.dimension = dimension
            self.readParameters = readParameters
            self.writeParameters = writeParameters
        }
    }
}
