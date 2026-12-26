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
    public struct ConversionJobs: ConversionJobs.Interface, Sendable {
        public protocol Interface {
            func list(_ query: PineconeContracts.API.ConversionJobs.Request.ListQuery) async throws(Pinecone.Failure) -> Pinecone.ConversionJobList
            func get(jobId: String) async throws(Pinecone.Failure) -> Pinecone.ConversionJobModel
            func cancel(jobId: String) async throws(Pinecone.Failure) -> Pinecone.ConversionJobModel
        }
    }
}

extension PineconeContracts.API.ConversionJobs: HTTP.Interface {}

extension PineconeContracts.API.ConversionJobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "conversion-jobs"
        HTTP.Query.form(PineconeContracts.API.ConversionJobs.Request.ListQuery.self)
    }
}

extension PineconeContracts.API.ConversionJobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "conversion-jobs"
        \.jobId
    }
}

extension PineconeContracts.API.ConversionJobs.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "conversion-jobs"
        \.jobId
        "cancel"
    }
}

extension PineconeContracts.API.ConversionJobs {
    public enum Request {}
}

extension PineconeContracts.API.ConversionJobs.Request {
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
