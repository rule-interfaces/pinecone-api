public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchInput: Hashable, Sendable, JSON.Coded {
        public var sessionId: String
        public var queryId: String
        public var ask: String
        public var messages: [Pinecone.Nexus.SearchInput.Messages]
        public var models: [String]
        public var tools: [String]
        public var scope: [String]
        public var turnTimeoutSeconds: Int64
        public var shape: JSON?
        public var instructions: String?
        public var retrieval: Pinecone.Nexus.SearchInput.Retrieval?
        public var comparisonGroup: String?

        public init(
            sessionId: String,
            queryId: String,
            ask: String,
            messages: [Pinecone.Nexus.SearchInput.Messages],
            models: [String],
            tools: [String],
            scope: [String],
            turnTimeoutSeconds: Int64,
            shape: JSON? = nil,
            instructions: String? = nil,
            retrieval: Pinecone.Nexus.SearchInput.Retrieval? = nil,
            comparisonGroup: String? = nil
        ) {
            self.sessionId = sessionId
            self.queryId = queryId
            self.ask = ask
            self.messages = messages
            self.models = models
            self.tools = tools
            self.scope = scope
            self.turnTimeoutSeconds = turnTimeoutSeconds
            self.shape = shape
            self.instructions = instructions
            self.retrieval = retrieval
            self.comparisonGroup = comparisonGroup
        }
    }
}

extension Pinecone.Nexus.SearchInput {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: String

        public init(role: String, content: String) {
            self.role = role
            self.content = content
        }
    }
}

extension Pinecone.Nexus.SearchInput {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retrieval: Hashable, Sendable, JSON.Coded {
        public var retrievalOnly: Bool?
        public var pointersOnly: Bool?
        public var chunksOnly: Bool?
        public var artifactsOnly: Bool?
        public var maxRetrieved: Int64?
        public var maxRetrievedChars: Int64?
        public var compose: Bool?
        public var maxSteps: Int64?
        public var thinkingLevel: String?

        public init(
            retrievalOnly: Bool? = nil,
            pointersOnly: Bool? = nil,
            chunksOnly: Bool? = nil,
            artifactsOnly: Bool? = nil,
            maxRetrieved: Int64? = nil,
            maxRetrievedChars: Int64? = nil,
            compose: Bool? = nil,
            maxSteps: Int64? = nil,
            thinkingLevel: String? = nil
        ) {
            self.retrievalOnly = retrievalOnly
            self.pointersOnly = pointersOnly
            self.chunksOnly = chunksOnly
            self.artifactsOnly = artifactsOnly
            self.maxRetrieved = maxRetrieved
            self.maxRetrievedChars = maxRetrievedChars
            self.compose = compose
            self.maxSteps = maxSteps
            self.thinkingLevel = thinkingLevel
        }
    }
}
