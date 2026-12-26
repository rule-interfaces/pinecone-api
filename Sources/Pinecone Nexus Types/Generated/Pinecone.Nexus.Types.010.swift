public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextStats: Hashable, Sendable, JSON.Coded {
        public var tasksTotal: Int64
        public var tasksActive: Int64
        public var tasksCompleted: Int64
        public var tasksFailed: Int64
        public var tasksCancelled: Int64
        public var tokensTotal: Int64
        public var runtimeSeconds: Int64

        public init(tasksTotal: Int64, tasksActive: Int64, tasksCompleted: Int64, tasksFailed: Int64, tasksCancelled: Int64, tokensTotal: Int64, runtimeSeconds: Int64) {
            self.tasksTotal = tasksTotal
            self.tasksActive = tasksActive
            self.tasksCompleted = tasksCompleted
            self.tasksFailed = tasksFailed
            self.tasksCancelled = tasksCancelled
            self.tokensTotal = tokensTotal
            self.runtimeSeconds = runtimeSeconds
        }
    }
}
