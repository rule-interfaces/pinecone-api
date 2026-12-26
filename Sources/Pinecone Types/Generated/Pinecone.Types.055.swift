public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceModel: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var spec: Pinecone.WorkspaceSpec
        public var host: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Pinecone.WorkspaceModel.Status

        public init(
            name: String,
            spec: Pinecone.WorkspaceSpec,
            host: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Pinecone.WorkspaceModel.Status
        ) {
            self.name = name
            self.spec = spec
            self.host = host
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.status = status
        }
    }
}

extension Pinecone.WorkspaceModel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        public var ready: Bool
        public var state: String

        public init(ready: Bool, state: String) {
            self.ready = ready
            self.state = state
        }
    }
}
