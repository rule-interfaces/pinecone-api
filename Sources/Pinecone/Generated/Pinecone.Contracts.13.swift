public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pinecone_Types

extension PineconeContracts.API.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Pinecone.Failure) -> Pinecone.OrganizationList
            func get(organizationId: String) async throws(Pinecone.Failure) -> Pinecone.Organization
            func update(organizationId: String, _ request: PineconeContracts.API.Admin.Organizations.Request.Update) async throws(Pinecone.Failure) -> Pinecone.Organization
            func delete(organizationId: String) async throws(Pinecone.Failure)
        }
    }
}

extension PineconeContracts.API.Admin.Organizations: HTTP.Interface {}

extension PineconeContracts.API.Admin.Organizations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/organizations"
    }
}

extension PineconeContracts.API.Admin.Organizations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/organizations"
        \.organizationId
    }
}

extension PineconeContracts.API.Admin.Organizations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "admin/organizations"
        \.organizationId
        HTTP.Body.json(PineconeContracts.API.Admin.Organizations.Request.Update.self)
    }
}

extension PineconeContracts.API.Admin.Organizations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/organizations"
        \.organizationId
    }
}

extension PineconeContracts.API.Admin.Organizations {
    public enum Request {}
}

extension PineconeContracts.API.Admin.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}
