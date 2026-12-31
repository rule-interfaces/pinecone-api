public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StageProgress: Hashable, Sendable, JSON.Coded {
        public var phase: String
        public var done: Int64
        public var total: Int64

        public init(phase: String, done: Int64, total: Int64) {
            self.phase = phase
            self.done = done
            self.total = total
        }
    }
}
