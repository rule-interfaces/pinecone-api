public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostUsageExport: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: String
        public var format: String
        public var periodStart: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var periodEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var fileExpired: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var dataAvailableThrough: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var rowCount: Int64?
        public var sizeBytes: Int64?
        public var downloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var downloadUrlExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fileExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: Pinecone.CostUsageExportError?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: String,
            format: String,
            periodStart: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            periodEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            fileExpired: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            dataAvailableThrough: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            rowCount: Int64? = nil,
            sizeBytes: Int64? = nil,
            downloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            downloadUrlExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fileExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: Pinecone.CostUsageExportError? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.status = status
            self.format = format
            self.periodStart = periodStart
            self.periodEnd = periodEnd
            self.fileExpired = fileExpired
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.dataAvailableThrough = dataAvailableThrough
            self.rowCount = rowCount
            self.sizeBytes = sizeBytes
            self.downloadUrl = downloadUrl
            self.downloadUrlExpiresAt = downloadUrlExpiresAt
            self.fileExpiresAt = fileExpiresAt
            self.error = error
            self.startedAt = startedAt
            self.finishedAt = finishedAt
        }
    }
}
