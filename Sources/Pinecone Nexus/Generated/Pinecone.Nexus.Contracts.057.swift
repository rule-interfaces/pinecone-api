public import Async_Sequence
public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path {
    public struct Query: Sendable {
        package let contract: PineconeNexusContracts.API
    }
}

extension Pinecone.Nexus.Path {
    public var query: Pinecone.Nexus.Path.Query { .init(contract: contract) }
}

extension Pinecone.Nexus.Path.Query {
    public func create(
        ask: String,
        scope: [String]? = nil,
        sessionId: String? = nil,
        previousQueryId: String? = nil,
        workflow: String? = nil,
        systemPrompt: String? = nil,
        guardrails: String? = nil,
        shape: JSON? = nil,
        model: String? = nil,
        models: [String]? = nil,
        tools: [String]? = nil,
        filter: JSON? = nil,
        background: Bool? = nil,
        timeoutSeconds: Int64? = nil,
        maxSteps: Int64? = nil,
        thinkingLevel: String? = nil,
        compose: Bool? = nil,
        retrievalOnly: Bool? = nil,
        pointersOnly: Bool? = nil,
        chunksOnly: Bool? = nil,
        artifactsOnly: Bool? = nil,
        maxRetrieved: Int64? = nil,
        maxRetrievedChars: Int64? = nil,
        comparisonGroup: String? = nil
    ) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.Query {
        try await self.contract.query.create(
            PineconeNexusContracts.API.Query.Request.Create(
                ask: ask,
                scope: scope,
                sessionId: sessionId,
                previousQueryId: previousQueryId,
                workflow: workflow,
                systemPrompt: systemPrompt,
                guardrails: guardrails,
                shape: shape,
                model: model,
                models: models,
                tools: tools,
                filter: filter,
                background: background,
                timeoutSeconds: timeoutSeconds,
                maxSteps: maxSteps,
                thinkingLevel: thinkingLevel,
                compose: compose,
                retrievalOnly: retrievalOnly,
                pointersOnly: pointersOnly,
                chunksOnly: chunksOnly,
                artifactsOnly: artifactsOnly,
                maxRetrieved: maxRetrieved,
                maxRetrievedChars: maxRetrievedChars,
                comparisonGroup: comparisonGroup
            )
        ).body
    }

    public func createStream(
        ask: String,
        scope: [String]? = nil,
        sessionId: String? = nil,
        previousQueryId: String? = nil,
        workflow: String? = nil,
        systemPrompt: String? = nil,
        guardrails: String? = nil,
        shape: JSON? = nil,
        model: String? = nil,
        models: [String]? = nil,
        tools: [String]? = nil,
        filter: JSON? = nil,
        background: Bool? = nil,
        timeoutSeconds: Int64? = nil,
        maxSteps: Int64? = nil,
        thinkingLevel: String? = nil,
        compose: Bool? = nil,
        retrievalOnly: Bool? = nil,
        pointersOnly: Bool? = nil,
        chunksOnly: Bool? = nil,
        artifactsOnly: Bool? = nil,
        maxRetrieved: Int64? = nil,
        maxRetrievedChars: Int64? = nil,
        comparisonGroup: String? = nil
    ) async throws(Pinecone.Nexus.Failure) -> Async.Sequence.Witness<Pinecone.Nexus.QueryStream, Pinecone.Nexus.Failure> {
        try await self.contract.query.createStream(
            PineconeNexusContracts.API.Query.Request.Create(
                ask: ask,
                scope: scope,
                sessionId: sessionId,
                previousQueryId: previousQueryId,
                workflow: workflow,
                systemPrompt: systemPrompt,
                guardrails: guardrails,
                shape: shape,
                model: model,
                models: models,
                tools: tools,
                filter: filter,
                background: background,
                timeoutSeconds: timeoutSeconds,
                maxSteps: maxSteps,
                thinkingLevel: thinkingLevel,
                compose: compose,
                retrievalOnly: retrievalOnly,
                pointersOnly: pointersOnly,
                chunksOnly: chunksOnly,
                artifactsOnly: artifactsOnly,
                maxRetrieved: maxRetrieved,
                maxRetrievedChars: maxRetrievedChars,
                comparisonGroup: comparisonGroup
            )
        )
    }

    public func createReply(
        ask: String,
        scope: [String]? = nil,
        sessionId: String? = nil,
        previousQueryId: String? = nil,
        workflow: String? = nil,
        systemPrompt: String? = nil,
        guardrails: String? = nil,
        shape: JSON? = nil,
        model: String? = nil,
        models: [String]? = nil,
        tools: [String]? = nil,
        filter: JSON? = nil,
        background: Bool? = nil,
        timeoutSeconds: Int64? = nil,
        maxSteps: Int64? = nil,
        thinkingLevel: String? = nil,
        compose: Bool? = nil,
        retrievalOnly: Bool? = nil,
        pointersOnly: Bool? = nil,
        chunksOnly: Bool? = nil,
        artifactsOnly: Bool? = nil,
        maxRetrieved: Int64? = nil,
        maxRetrievedChars: Int64? = nil,
        comparisonGroup: String? = nil
    ) async throws(Pinecone.Nexus.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Pinecone.Nexus.Query> {
        try await self.contract.query.create(
            PineconeNexusContracts.API.Query.Request.Create(
                ask: ask,
                scope: scope,
                sessionId: sessionId,
                previousQueryId: previousQueryId,
                workflow: workflow,
                systemPrompt: systemPrompt,
                guardrails: guardrails,
                shape: shape,
                model: model,
                models: models,
                tools: tools,
                filter: filter,
                background: background,
                timeoutSeconds: timeoutSeconds,
                maxSteps: maxSteps,
                thinkingLevel: thinkingLevel,
                compose: compose,
                retrievalOnly: retrievalOnly,
                pointersOnly: pointersOnly,
                chunksOnly: chunksOnly,
                artifactsOnly: artifactsOnly,
                maxRetrieved: maxRetrieved,
                maxRetrievedChars: maxRetrievedChars,
                comparisonGroup: comparisonGroup
            )
        )
    }
}
