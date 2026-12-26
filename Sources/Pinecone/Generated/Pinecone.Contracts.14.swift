public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Pinecone_Types

extension PineconeContracts.API.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKeys: ApiKeys.Interface, Sendable {
        public protocol Interface {
            func get(apiKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Pinecone.Failure) -> Pinecone.APIKey
            func update(apiKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: PineconeContracts.API.Admin.ApiKeys.Request.Update) async throws(Pinecone.Failure) -> Pinecone.APIKey
            func delete(apiKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Pinecone.Failure)
        }
    }
}

extension PineconeContracts.API.Admin.ApiKeys: HTTP.Interface {}

extension PineconeContracts.API.Admin.ApiKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/api-keys"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension PineconeContracts.API.Admin.ApiKeys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "admin/api-keys"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(PineconeContracts.API.Admin.ApiKeys.Request.Update.self)
    }
}

extension PineconeContracts.API.Admin.ApiKeys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/api-keys"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension PineconeContracts.API.Admin.ApiKeys {
    public enum Request {}
}

extension PineconeContracts.API.Admin.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var roles: [String]?

        public init(name: String? = nil, roles: [String]? = nil) {
            self.name = name
            self.roles = roles
        }
    }
}
