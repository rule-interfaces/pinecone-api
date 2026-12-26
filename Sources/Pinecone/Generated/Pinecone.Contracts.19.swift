public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Pinecone_Types

extension PineconeContracts.API.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CostUsageExports: CostUsageExports.Interface, Sendable {
        public protocol Interface {
            func list(_ query: PineconeContracts.API.Admin.CostUsageExports.Request.ListQuery) async throws(Pinecone.Failure) -> Pinecone.CostUsageExportList
            func create(_ request: PineconeContracts.API.Admin.CostUsageExports.Request.Create) async throws(Pinecone.Failure) -> Pinecone.CostUsageExport
            func get(costUsageExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Pinecone.Failure) -> Pinecone.CostUsageExport
        }
    }
}

extension PineconeContracts.API.Admin.CostUsageExports: HTTP.Interface {}

extension PineconeContracts.API.Admin.CostUsageExports.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/cost-usage-exports"
        HTTP.Query.form(PineconeContracts.API.Admin.CostUsageExports.Request.ListQuery.self)
    }
}

extension PineconeContracts.API.Admin.CostUsageExports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/cost-usage-exports"
        HTTP.Body.json(PineconeContracts.API.Admin.CostUsageExports.Request.Create.self)
    }
}

extension PineconeContracts.API.Admin.CostUsageExports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/cost-usage-exports"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension PineconeContracts.API.Admin.CostUsageExports {
    public enum Request {}
}

extension PineconeContracts.API.Admin.CostUsageExports.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: Pinecone.Joined<String>?
        public var limit: Int64?
        @Named("paginationToken")
        public var paginationToken: String?

        public init(status: Pinecone.Joined<String>? = nil, limit: Int64? = nil, paginationToken: String? = nil) {
            self.status = status
            self.limit = limit
            self.paginationToken = paginationToken
        }
    }
}

extension PineconeContracts.API.Admin.CostUsageExports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var periodStart: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var periodEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(periodStart: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, periodEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) {
            self.periodStart = periodStart
            self.periodEnd = periodEnd
        }
    }
}
