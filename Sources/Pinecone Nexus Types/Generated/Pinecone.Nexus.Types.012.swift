public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowTriggerResponse: Hashable, Sendable, JSON.Coded {
        public var taskId: String
        public var state: String
        public var exploring: Bool?
        public var profiling: Bool?
        public var importing: Bool?

        public init(taskId: String, state: String, exploring: Bool? = nil, profiling: Bool? = nil, importing: Bool? = nil) {
            self.taskId = taskId
            self.state = state
            self.exploring = exploring
            self.profiling = profiling
            self.importing = importing
        }
    }
}
