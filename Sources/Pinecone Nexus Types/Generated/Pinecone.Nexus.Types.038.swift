public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var projectId: String
        public var createdBy: String
        public var workflow: String
        public var state: String
        public var input: Pinecone.Nexus.TaskInput
        public var steps: [Pinecone.Nexus.TaskStep]
        public var tokensPrompt: Int64
        public var tokensCompletion: Int64
        public var runtimeSeconds: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var contextId: String?
        public var agentId: String?
        public var sessionId: String?
        public var error: String?
        public var output: Pinecone.Nexus.TaskOutput?
        public var stepsTotal: Int64?
        public var runningFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var timeoutSeconds: Int64?
        public var timeoutAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastActivityAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var schedule: String?
        public var scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var parentTaskId: String?
        public var progress: Pinecone.Nexus.TaskProgress?

        public init(
            id: String,
            projectId: String,
            createdBy: String,
            workflow: String,
            state: String,
            input: Pinecone.Nexus.TaskInput,
            steps: [Pinecone.Nexus.TaskStep],
            tokensPrompt: Int64,
            tokensCompletion: Int64,
            runtimeSeconds: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            contextId: String? = nil,
            agentId: String? = nil,
            sessionId: String? = nil,
            error: String? = nil,
            output: Pinecone.Nexus.TaskOutput? = nil,
            stepsTotal: Int64? = nil,
            runningFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeoutSeconds: Int64? = nil,
            timeoutAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastActivityAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            schedule: String? = nil,
            scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            parentTaskId: String? = nil,
            progress: Pinecone.Nexus.TaskProgress? = nil
        ) {
            self.id = id
            self.projectId = projectId
            self.createdBy = createdBy
            self.workflow = workflow
            self.state = state
            self.input = input
            self.steps = steps
            self.tokensPrompt = tokensPrompt
            self.tokensCompletion = tokensCompletion
            self.runtimeSeconds = runtimeSeconds
            self.createdAt = createdAt
            self.contextId = contextId
            self.agentId = agentId
            self.sessionId = sessionId
            self.error = error
            self.output = output
            self.stepsTotal = stepsTotal
            self.runningFrom = runningFrom
            self.timeoutSeconds = timeoutSeconds
            self.timeoutAt = timeoutAt
            self.archivedAt = archivedAt
            self.lastActivityAt = lastActivityAt
            self.schedule = schedule
            self.scheduledAt = scheduledAt
            self.parentTaskId = parentTaskId
            self.progress = progress
        }
    }
}
