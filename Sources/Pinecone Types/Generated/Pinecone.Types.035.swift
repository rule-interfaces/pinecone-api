public import Coder
public import Email
import Email_JSON
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var name: String?
        public var accounts: [Pinecone.UserAccount]?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, email: Coder::Coder.Text<Email::Email.Address>, name: String? = nil, accounts: [Pinecone.UserAccount]? = nil) {
            self.id = id
            self.email = email
            self.name = name
            self.accounts = accounts
        }
    }
}
