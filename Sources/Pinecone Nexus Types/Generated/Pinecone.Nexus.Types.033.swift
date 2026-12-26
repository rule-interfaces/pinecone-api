public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionWithQueries: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var projectId: String
        public var createdBy: String
        public var scope: [String]
        public var models: [String]
        public var tools: [String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var queries: [Pinecone.Nexus.Query]
        public var workspace: String?
        public var title: String?
        public var systemPrompt: String?
        public var guardrails: String?
        public var workflow: String?
        public var lastQueryId: String?

        public init(
            id: String,
            projectId: String,
            createdBy: String,
            scope: [String],
            models: [String],
            tools: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            queries: [Pinecone.Nexus.Query],
            workspace: String? = nil,
            title: String? = nil,
            systemPrompt: String? = nil,
            guardrails: String? = nil,
            workflow: String? = nil,
            lastQueryId: String? = nil
        ) {
            self.id = id
            self.projectId = projectId
            self.createdBy = createdBy
            self.scope = scope
            self.models = models
            self.tools = tools
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.queries = queries
            self.workspace = workspace
            self.title = title
            self.systemPrompt = systemPrompt
            self.guardrails = guardrails
            self.workflow = workflow
            self.lastQueryId = lastQueryId
        }
    }
}
