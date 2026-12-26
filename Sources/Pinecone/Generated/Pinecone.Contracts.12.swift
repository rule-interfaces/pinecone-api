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
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var apiKeys: PineconeContracts.API.Admin.Projects.ApiKeys { get }
            func list() async throws(Pinecone.Failure) -> Pinecone.ProjectList
            func create(_ request: PineconeContracts.API.Admin.Projects.Request.Create) async throws(Pinecone.Failure) -> Pinecone.Project
            func get(projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Pinecone.Failure) -> Pinecone.Project
            func update(projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: PineconeContracts.API.Admin.Projects.Request.Update) async throws(Pinecone.Failure) -> Pinecone.Project
            func delete(projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Pinecone.Failure)
        }
    }
}

extension PineconeContracts.API.Admin.Projects: HTTP.Interface {}

extension PineconeContracts.API.Admin.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/projects"
    }
}

extension PineconeContracts.API.Admin.Projects.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/projects"
        HTTP.Body.json(PineconeContracts.API.Admin.Projects.Request.Create.self)
    }
}

extension PineconeContracts.API.Admin.Projects.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension PineconeContracts.API.Admin.Projects.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "admin/projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(PineconeContracts.API.Admin.Projects.Request.Update.self)
    }
}

extension PineconeContracts.API.Admin.Projects.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension PineconeContracts.API.Admin.Projects {
    public enum Request {}
}

extension PineconeContracts.API.Admin.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var maxPods: Int64?
        public var forceEncryptionWithCmek: Bool?

        public init(name: String, maxPods: Int64? = nil, forceEncryptionWithCmek: Bool? = nil) {
            self.name = name
            self.maxPods = maxPods
            self.forceEncryptionWithCmek = forceEncryptionWithCmek
        }
    }
}

extension PineconeContracts.API.Admin.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var maxPods: Int64?
        public var forceEncryptionWithCmek: Bool?

        public init(name: String? = nil, maxPods: Int64? = nil, forceEncryptionWithCmek: Bool? = nil) {
            self.name = name
            self.maxPods = maxPods
            self.forceEncryptionWithCmek = forceEncryptionWithCmek
        }
    }
}
