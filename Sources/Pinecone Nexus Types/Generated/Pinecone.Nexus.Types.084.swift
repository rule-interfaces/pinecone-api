public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExploreInput: Hashable, Sendable, JSON.Coded {
        public var guide: String
        public var trigger: String

        public init(guide: String, trigger: String) {
            self.guide = guide
            self.trigger = trigger
        }
    }
}
