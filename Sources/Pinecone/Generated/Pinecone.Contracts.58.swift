public import Coder
public import IETF_RFC_9562
public import Pinecone_Types

extension Pinecone.Path.Admin {
    public struct CostUsageExport: Sendable {
        package let contract: PineconeContracts.API
        package let costUsageExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Pinecone.Path.Admin {
    public func costUsageExport(_ costUsageExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Pinecone.Path.Admin.CostUsageExport {
        .init(contract: contract, costUsageExportId: costUsageExportId)
    }
}

extension Pinecone.Path.Admin.CostUsageExport {
    public func get() async throws(Pinecone.Failure) -> Pinecone.CostUsageExport { try await self.contract.admin.costUsageExports.get(costUsageExportId: self.costUsageExportId) }
}
