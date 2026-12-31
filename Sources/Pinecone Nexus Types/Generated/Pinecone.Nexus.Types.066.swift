public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateMatch: Hashable, Sendable, JSON.Coded {
        public var templateId: String
        public var rationale: String
        public var confidence: Double

        public init(templateId: String, rationale: String, confidence: Double) {
            self.templateId = templateId
            self.rationale = rationale
            self.confidence = confidence
        }
    }
}
