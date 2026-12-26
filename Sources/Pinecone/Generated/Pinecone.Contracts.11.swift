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

extension PineconeContracts.API.Admin.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKeys: ApiKeys.Interface, Sendable {
        public protocol Interface {
            func list(projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Pinecone.Failure) -> Pinecone.ListApiKeysResponse
            func create(
                projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: PineconeContracts.API.Admin.Projects.ApiKeys.Request.Create
            ) async throws(Pinecone.Failure) -> Pinecone.APIKeyWithSecret
        }
    }
}

extension PineconeContracts.API.Admin.Projects.ApiKeys: HTTP.Interface {}

extension PineconeContracts.API.Admin.Projects.ApiKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "api-keys"
    }
}

extension PineconeContracts.API.Admin.Projects.ApiKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "api-keys"
        HTTP.Body.json(PineconeContracts.API.Admin.Projects.ApiKeys.Request.Create.self)
    }
}

extension PineconeContracts.API.Admin.Projects.ApiKeys {
    public enum Request {}
}

extension PineconeContracts.API.Admin.Projects.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var roles: [String]?

        public init(name: String, roles: [String]? = nil) {
            self.name = name
            self.roles = roles
        }
    }
}
