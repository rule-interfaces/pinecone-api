public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API.Connectors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: PineconeNexusContracts.API.Connectors.Items.Request.GetQuery) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.ConnectorItemList
        }
    }
}

extension PineconeNexusContracts.API.Connectors.Items: HTTP.Interface {}

extension PineconeNexusContracts.API.Connectors.Items.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/connectors"
        \.id
        "items"
        HTTP.Query.form(PineconeNexusContracts.API.Connectors.Items.Request.GetQuery.self)
    }
}

extension PineconeNexusContracts.API.Connectors.Items {
    public enum Request {}
}

extension PineconeNexusContracts.API.Connectors.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var folder: String?

        public init(folder: String? = nil) {
            self.folder = folder
        }
    }
}
