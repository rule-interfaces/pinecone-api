import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Pinecone_Types

extension PineconeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RestoreJobs: RestoreJobs.Interface, Sendable {
        public protocol Interface {
            func list(_ query: PineconeContracts.API.RestoreJobs.Request.ListQuery) async throws(Pinecone.Failure) -> Pinecone.RestoreJobList
            func get(jobId: String) async throws(Pinecone.Failure) -> Pinecone.RestoreJobModel
        }
    }
}

extension PineconeContracts.API.RestoreJobs: HTTP.Interface {}

extension PineconeContracts.API.RestoreJobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restore-jobs"
        HTTP.Query.form(PineconeContracts.API.RestoreJobs.Request.ListQuery.self)
    }
}

extension PineconeContracts.API.RestoreJobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restore-jobs"
        \.jobId
    }
}

extension PineconeContracts.API.RestoreJobs {
    public enum Request {}
}

extension PineconeContracts.API.RestoreJobs.Request {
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
