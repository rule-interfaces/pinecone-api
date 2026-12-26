public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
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
    public struct Invites: Invites.Interface, Sendable {
        public protocol Interface {
            func list(_ query: PineconeContracts.API.Admin.Invites.Request.ListQuery) async throws(Pinecone.Failure) -> Pinecone.InviteList
            func create(_ request: PineconeContracts.API.Admin.Invites.Request.Create) async throws(Pinecone.Failure) -> Pinecone.Invite
            func get(inviteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Pinecone.Failure) -> Pinecone.Invite
            func delete(inviteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Pinecone.Failure)
            func resend(inviteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Pinecone.Failure) -> Pinecone.Invite
        }
    }
}

extension PineconeContracts.API.Admin.Invites: HTTP.Interface {}

extension PineconeContracts.API.Admin.Invites.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/invites"
        HTTP.Query.form(PineconeContracts.API.Admin.Invites.Request.ListQuery.self)
    }
}

extension PineconeContracts.API.Admin.Invites.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/invites"
        HTTP.Body.json(PineconeContracts.API.Admin.Invites.Request.Create.self)
    }
}

extension PineconeContracts.API.Admin.Invites.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/invites"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension PineconeContracts.API.Admin.Invites.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/invites"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension PineconeContracts.API.Admin.Invites.Resend: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/invites"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "resend"
    }
}

extension PineconeContracts.API.Admin.Invites {
    public enum Request {}
}

extension PineconeContracts.API.Admin.Invites.Request {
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

extension PineconeContracts.API.Admin.Invites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var roleBindings: [Pinecone.RoleBindingInput]

        public init(email: Coder::Coder.Text<Email::Email.Address>, roleBindings: [Pinecone.RoleBindingInput]) {
            self.email = email
            self.roleBindings = roleBindings
        }
    }
}
