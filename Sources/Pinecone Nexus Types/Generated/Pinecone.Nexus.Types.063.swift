public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskProgress: Hashable, Sendable, JSON.Coded {
        public var phase: Int64
        public var phases: Int64
        public var label: String
        public var pct: Double
        public var etaSeconds: Int64?

        public init(phase: Int64, phases: Int64, label: String, pct: Double, etaSeconds: Int64? = nil) {
            self.phase = phase
            self.phases = phases
            self.label = label
            self.pct = pct
            self.etaSeconds = etaSeconds
        }
    }
}
