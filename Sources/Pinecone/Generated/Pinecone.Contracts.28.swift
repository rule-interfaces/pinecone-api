public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Pinecone_Types

extension PineconeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            func list(_ query: PineconeContracts.API.Models.Request.ListQuery) async throws(Pinecone.Failure) -> Pinecone.ModelInfoList
            func get(modelName: String) async throws(Pinecone.Failure) -> Pinecone.ModelInfo
        }
    }
}

extension PineconeContracts.API.Models: HTTP.Interface {}

extension PineconeContracts.API.Models.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "models"
        HTTP.Query.form(PineconeContracts.API.Models.Request.ListQuery.self)
    }
}

extension PineconeContracts.API.Models.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "models"
        \.modelName
    }
}

extension PineconeContracts.API.Models {
    public enum Request {}
}

extension PineconeContracts.API.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var type: String?
        public var vectorType: String?
        public var modality: String?

        public init(type: String? = nil, vectorType: String? = nil, modality: String? = nil) {
            self.type = type
            self.vectorType = vectorType
            self.modality = modality
        }
    }
}
