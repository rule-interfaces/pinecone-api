public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TraceStep: Hashable, Sendable, JSON.Coded {
        public var stepId: String?
        public var commentary: String?
        public var code: Pinecone.Nexus.StepCode?
        public var calls: [Pinecone.Nexus.TraceCall]?
        public var strategy: Pinecone.Nexus.StepStrategy?
        public var cost: Pinecone.Nexus.StepCost?

        public init(
            stepId: String? = nil,
            commentary: String? = nil,
            code: Pinecone.Nexus.StepCode? = nil,
            calls: [Pinecone.Nexus.TraceCall]? = nil,
            strategy: Pinecone.Nexus.StepStrategy? = nil,
            cost: Pinecone.Nexus.StepCost? = nil
        ) {
            self.stepId = stepId
            self.commentary = commentary
            self.code = code
            self.calls = calls
            self.strategy = strategy
            self.cost = cost
        }
    }
}
