public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlossaryEntry: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var clause: String

        public init(type: String, name: String, clause: String) {
            self.type = type
            self.name = name
            self.clause = clause
        }
    }
}
