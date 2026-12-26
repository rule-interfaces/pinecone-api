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
import JSON
import JSON_IETF_RFC_9562
public import Pinecone_Types

extension PineconeContracts.API.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(_ query: PineconeContracts.API.Admin.Users.Request.ListQuery) async throws(Pinecone.Failure) -> Pinecone.UserList
            func get(userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Pinecone.Failure) -> Pinecone.User
            func delete(userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Pinecone.Failure)
        }
    }
}

extension PineconeContracts.API.Admin.Users: HTTP.Interface {}

extension PineconeContracts.API.Admin.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/users"
        HTTP.Query.form(PineconeContracts.API.Admin.Users.Request.ListQuery.self)
    }
}

extension PineconeContracts.API.Admin.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/users"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension PineconeContracts.API.Admin.Users.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/users"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension PineconeContracts.API.Admin.Users {
    public enum Request {}
}

extension PineconeContracts.API.Admin.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var limit: Int64?
        @Named("paginationToken")
        public var paginationToken: String?

        public init(email: Coder::Coder.Text<Email::Email.Address>? = nil, limit: Int64? = nil, paginationToken: String? = nil) {
            self.email = email
            self.limit = limit
            self.paginationToken = paginationToken
        }
    }
}
