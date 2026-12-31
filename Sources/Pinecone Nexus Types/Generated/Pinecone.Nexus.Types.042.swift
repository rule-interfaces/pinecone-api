public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchManifest: Hashable, Sendable, JSON.Coded {
        public var instructions: String?

        public init(instructions: String? = nil) {
            self.instructions = instructions
        }
    }
}
