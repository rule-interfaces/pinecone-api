public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDefaults: Hashable, Sendable, JSON.Coded {
        public var maxSteps: [String: Int64]
        public var thinkingLevels: [String]
        public var thinkingLevel: String

        public init(maxSteps: [String: Int64], thinkingLevels: [String], thinkingLevel: String) {
            self.maxSteps = maxSteps
            self.thinkingLevels = thinkingLevels
            self.thinkingLevel = thinkingLevel
        }
    }
}
