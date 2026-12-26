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
    public struct EmbedValue: EmbedValue.Interface, Sendable {
        public protocol Interface {
            func create(_ request: PineconeContracts.API.EmbedValue.Request.Create) async throws(Pinecone.Failure) -> Pinecone.EmbeddingsList
        }
    }
}

extension PineconeContracts.API.EmbedValue: HTTP.Interface {}

extension PineconeContracts.API.EmbedValue.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "embed"
        HTTP.Body.json(PineconeContracts.API.EmbedValue.Request.Create.self)
    }
}

extension PineconeContracts.API.EmbedValue {
    public enum Request {}
}

extension PineconeContracts.API.EmbedValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var inputs: [PineconeContracts.API.EmbedValue.Request.Create.Inputs]
        public var parameters: JSON?

        public init(model: String, inputs: [PineconeContracts.API.EmbedValue.Request.Create.Inputs], parameters: JSON? = nil) {
            self.model = model
            self.inputs = inputs
            self.parameters = parameters
        }
    }
}

extension PineconeContracts.API.EmbedValue.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Inputs: Hashable, Sendable, JSON.Coded {
        public var text: String?

        public init(text: String? = nil) {
            self.text = text
        }
    }
}
