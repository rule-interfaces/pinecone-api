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

extension PineconeNexusContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: PineconeNexusContracts.API.Sessions.Request.ListQuery) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.SessionList
            func get(id: String) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.SessionWithQueries
            func delete(id: String) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.DeletedSession
        }
    }
}

extension PineconeNexusContracts.API.Sessions: HTTP.Interface {}

extension PineconeNexusContracts.API.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/sessions"
        HTTP.Query.form(PineconeNexusContracts.API.Sessions.Request.ListQuery.self)
    }
}

extension PineconeNexusContracts.API.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/sessions"
        \.id
    }
}

extension PineconeNexusContracts.API.Sessions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/sessions"
        \.id
    }
}

extension PineconeNexusContracts.API.Sessions {
    public enum Request {}
}

extension PineconeNexusContracts.API.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var queriesActive: Bool?

        public init(limit: Int64? = nil, queriesActive: Bool? = nil) {
            self.limit = limit
            self.queriesActive = queriesActive
        }
    }
}
