public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManifestSuggestion: Hashable, Sendable, JSON.Coded {
        public var matches: [Pinecone.Nexus.TemplateMatch]
        public var none: Bool
        public var exploredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var taskId: String?

        public init(matches: [Pinecone.Nexus.TemplateMatch], none: Bool, exploredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, taskId: String? = nil) {
            self.matches = matches
            self.none = none
            self.exploredAt = exploredAt
            self.taskId = taskId
        }
    }
}
