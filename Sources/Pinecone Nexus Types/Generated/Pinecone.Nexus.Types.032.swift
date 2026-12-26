public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionList: Hashable, Sendable, JSON.Coded {
        public var sessions: [Pinecone.Nexus.Session]
        public var queriesActive: Int64?

        public init(sessions: [Pinecone.Nexus.Session], queriesActive: Int64? = nil) {
            self.sessions = sessions
            self.queriesActive = queriesActive
        }
    }
}
