public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperationModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var operationType: String
        public var status: String
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var fileId: String?
        public var completedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var percentComplete: Int32?
        public var errorMessage: String?
        public var ingestionUnits: Double?

        public init(
            id: String,
            operationType: String,
            status: String,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            fileId: String? = nil,
            completedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            percentComplete: Int32? = nil,
            errorMessage: String? = nil,
            ingestionUnits: Double? = nil
        ) {
            self.id = id
            self.operationType = operationType
            self.status = status
            self.createdOn = createdOn
            self.fileId = fileId
            self.completedOn = completedOn
            self.percentComplete = percentComplete
            self.errorMessage = errorMessage
            self.ingestionUnits = ingestionUnits
        }
    }
}
