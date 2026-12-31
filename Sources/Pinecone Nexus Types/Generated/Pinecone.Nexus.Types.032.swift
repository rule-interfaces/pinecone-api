public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectTaskStats: Hashable, Sendable, JSON.Coded {
        public var tasksTotal: Int64
        public var tasksActive: Int64
        public var tasksCompleted: Int64
        public var tasksCancelled: Int64
        public var tasksByState: [String: Int64]
        public var tasksByWorkflow: [String: Int64]
        public var capturedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            tasksTotal: Int64,
            tasksActive: Int64,
            tasksCompleted: Int64,
            tasksCancelled: Int64,
            tasksByState: [String: Int64],
            tasksByWorkflow: [String: Int64],
            capturedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.tasksTotal = tasksTotal
            self.tasksActive = tasksActive
            self.tasksCompleted = tasksCompleted
            self.tasksCancelled = tasksCancelled
            self.tasksByState = tasksByState
            self.tasksByWorkflow = tasksByWorkflow
            self.capturedAt = capturedAt
        }
    }
}
