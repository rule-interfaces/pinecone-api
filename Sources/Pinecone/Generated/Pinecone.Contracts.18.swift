public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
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
    public struct RoleBindings: RoleBindings.Interface, Sendable {
        public protocol Interface {
            func list(_ query: PineconeContracts.API.Admin.RoleBindings.Request.ListQuery) async throws(Pinecone.Failure) -> Pinecone.RoleBindingList
            func create(_ request: PineconeContracts.API.Admin.RoleBindings.Request.Create) async throws(Pinecone.Failure) -> Pinecone.RoleBinding
            func get(roleBindingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Pinecone.Failure) -> Pinecone.RoleBinding
            func delete(roleBindingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Pinecone.Failure)
        }
    }
}

extension PineconeContracts.API.Admin.RoleBindings: HTTP.Interface {}

extension PineconeContracts.API.Admin.RoleBindings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/role-bindings"
        HTTP.Query.form(PineconeContracts.API.Admin.RoleBindings.Request.ListQuery.self)
    }
}

extension PineconeContracts.API.Admin.RoleBindings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/role-bindings"
        HTTP.Body.json(PineconeContracts.API.Admin.RoleBindings.Request.Create.self)
    }
}

extension PineconeContracts.API.Admin.RoleBindings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/role-bindings"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension PineconeContracts.API.Admin.RoleBindings.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/role-bindings"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension PineconeContracts.API.Admin.RoleBindings {
    public enum Request {}
}

extension PineconeContracts.API.Admin.RoleBindings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var principalType: String?
        public var principalId: String?
        public var resourceType: String?
        public var resourceId: String?
        public var role: String?
        public var limit: Int64?
        @Named("paginationToken")
        public var paginationToken: String?

        public init(
            principalType: String? = nil,
            principalId: String? = nil,
            resourceType: String? = nil,
            resourceId: String? = nil,
            role: String? = nil,
            limit: Int64? = nil,
            paginationToken: String? = nil
        ) {
            self.principalType = principalType
            self.principalId = principalId
            self.resourceType = resourceType
            self.resourceId = resourceId
            self.role = role
            self.limit = limit
            self.paginationToken = paginationToken
        }
    }
}

extension PineconeContracts.API.Admin.RoleBindings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var principalType: String
        public var principalId: String
        public var resourceType: String
        public var role: String
        public var resourceId: String?

        public init(principalType: String, principalId: String, resourceType: String, role: String, resourceId: String? = nil) {
            self.principalType = principalType
            self.principalId = principalId
            self.resourceType = resourceType
            self.role = role
            self.resourceId = resourceId
        }
    }
}
