import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pinecone_Index_Types

extension PineconeIndexContracts.API.Vectors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Update: Update.Interface, Sendable {
        public protocol Interface {
            func create(_ request: PineconeIndexContracts.API.Vectors.Update.Request.Create) async throws(Pinecone.Index.Failure) -> Pinecone.Index.UpdateResponse
        }
    }
}

extension PineconeIndexContracts.API.Vectors.Update: HTTP.Interface {}

extension PineconeIndexContracts.API.Vectors.Update.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "vectors/update"
        HTTP.Body.json(PineconeIndexContracts.API.Vectors.Update.Request.Create.self)
    }
}

extension PineconeIndexContracts.API.Vectors.Update {
    public enum Request {}
}

extension PineconeIndexContracts.API.Vectors.Update.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var values: [Double]?
        @Named("sparseValues")
        public var sparseValues: Pinecone.Index.SparseValues?
        @Named("setMetadata")
        public var setMetadata: [String: JSON]?
        public var namespace: String?
        public var filter: JSON?
        @Named("dryRun")
        public var dryRun: Bool?

        public init(
            id: String? = nil,
            values: [Double]? = nil,
            sparseValues: Pinecone.Index.SparseValues? = nil,
            setMetadata: [String: JSON]? = nil,
            namespace: String? = nil,
            filter: JSON? = nil,
            dryRun: Bool? = nil
        ) {
            self.id = id
            self.values = values
            self.sparseValues = sparseValues
            self.setMetadata = setMetadata
            self.namespace = namespace
            self.filter = filter
            self.dryRun = dryRun
        }
    }
}
