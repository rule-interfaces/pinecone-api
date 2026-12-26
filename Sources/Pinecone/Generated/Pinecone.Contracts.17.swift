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
    public struct ServiceAccounts: ServiceAccounts.Interface, Sendable {
        public protocol Interface {
            func list(_ query: PineconeContracts.API.Admin.ServiceAccounts.Request.ListQuery) async throws(Pinecone.Failure) -> Pinecone.ServiceAccountList
            func create(_ request: PineconeContracts.API.Admin.ServiceAccounts.Request.Create) async throws(Pinecone.Failure) -> Pinecone.ServiceAccountWithSecret
            func get(serviceAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Pinecone.Failure) -> Pinecone.ServiceAccount
            func update(
                serviceAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: PineconeContracts.API.Admin.ServiceAccounts.Request.Update
            ) async throws(Pinecone.Failure) -> Pinecone.ServiceAccount
            func delete(serviceAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Pinecone.Failure)
            func rotateSecret(serviceAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Pinecone.Failure) -> Pinecone.ServiceAccountWithSecret
        }
    }
}

extension PineconeContracts.API.Admin.ServiceAccounts: HTTP.Interface {}

extension PineconeContracts.API.Admin.ServiceAccounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/service-accounts"
        HTTP.Query.form(PineconeContracts.API.Admin.ServiceAccounts.Request.ListQuery.self)
    }
}

extension PineconeContracts.API.Admin.ServiceAccounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/service-accounts"
        HTTP.Body.json(PineconeContracts.API.Admin.ServiceAccounts.Request.Create.self)
    }
}

extension PineconeContracts.API.Admin.ServiceAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/service-accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension PineconeContracts.API.Admin.ServiceAccounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "admin/service-accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(PineconeContracts.API.Admin.ServiceAccounts.Request.Update.self)
    }
}

extension PineconeContracts.API.Admin.ServiceAccounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/service-accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension PineconeContracts.API.Admin.ServiceAccounts.RotateSecret: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/service-accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "rotate-secret"
    }
}

extension PineconeContracts.API.Admin.ServiceAccounts {
    public enum Request {}
}

extension PineconeContracts.API.Admin.ServiceAccounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        @Named("paginationToken")
        public var paginationToken: String?

        public init(limit: Int64? = nil, paginationToken: String? = nil) {
            self.limit = limit
            self.paginationToken = paginationToken
        }
    }
}

extension PineconeContracts.API.Admin.ServiceAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var roleBindings: [Pinecone.RoleBindingInput]?

        public init(name: String, roleBindings: [Pinecone.RoleBindingInput]? = nil) {
            self.name = name
            self.roleBindings = roleBindings
        }
    }
}

extension PineconeContracts.API.Admin.ServiceAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}
