public import Coder
public import Form
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import Pinecone_Types

extension Pinecone.Path.Admin {
    public struct CostUsageExports: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path.Admin {
    public var costUsageExports: Pinecone.Path.Admin.CostUsageExports { .init(contract: contract) }
}

extension Pinecone.Path.Admin.CostUsageExports {
    public func list(status: Pinecone.Joined<String>? = nil, limit: Int64? = nil, paginationToken: String? = nil) async throws(Pinecone.Failure) -> Pinecone.CostUsageExportList {
        try await self.contract.admin.costUsageExports.list(PineconeContracts.API.Admin.CostUsageExports.Request.ListQuery(status: status, limit: limit, paginationToken: paginationToken))
    }

    public func create(
        periodStart: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        periodEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(Pinecone.Failure) -> Pinecone.CostUsageExport {
        try await self.contract.admin.costUsageExports.create(PineconeContracts.API.Admin.CostUsageExports.Request.Create(periodStart: periodStart, periodEnd: periodEnd))
    }
}
