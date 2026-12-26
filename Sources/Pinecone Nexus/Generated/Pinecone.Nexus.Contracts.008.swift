public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connectors: Connectors.Interface, Sendable {
        public protocol Interface {
            var oauth: PineconeNexusContracts.API.Connectors.Oauth { get }
            var keys: PineconeNexusContracts.API.Connectors.Keys { get }
            var items: PineconeNexusContracts.API.Connectors.Items { get }
            func list(_ query: PineconeNexusContracts.API.Connectors.Request.ListQuery) async throws(Pinecone.Nexus.Failure) -> [Pinecone.Nexus.ConnectorView]
            func get(id: String) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.ConnectorView
            func delete(id: String) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.DeletedConnector
        }
    }
}

extension PineconeNexusContracts.API.Connectors: HTTP.Interface {}

extension PineconeNexusContracts.API.Connectors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/connectors"
        HTTP.Query.form(PineconeNexusContracts.API.Connectors.Request.ListQuery.self)
    }
}

extension PineconeNexusContracts.API.Connectors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/connectors"
        \.id
    }
}

extension PineconeNexusContracts.API.Connectors.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/connectors"
        \.id
    }
}

extension PineconeNexusContracts.API.Connectors {
    public enum Request {}
}

extension PineconeNexusContracts.API.Connectors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var kind: String?

        public init(kind: String? = nil) {
            self.kind = kind
        }
    }
}
