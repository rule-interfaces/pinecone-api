public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var slug: String
        public var name: String
        public var kind: String
        public var createdBy: String
        public var isOptimizing: Bool
        public var hasSources: Bool
        public var isCurating: Bool
        public var isImporting: Bool
        public var isExploring: Bool
        public var isRestoring: Bool
        public var isGrooming: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var workspace: String?
        public var description: String?
        public var guide: String?
        public var manifest: Pinecone.Nexus.ContextResponse.Manifest?
        public var semanticIndex: String?
        public var keywordIndex: String?
        public var optimizeTaskId: String?
        public var optimizeScore: Double?
        public var optimizeIterations: Int64?
        public var lastOptimizedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastCuratedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastSourceImportAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var curateTaskId: String?
        public var importTaskId: String?
        public var exploreTaskId: String?
        public var restoreTaskId: String?
        public var manifestSuggestion: Pinecone.Nexus.ManifestSuggestion?
        public var sampleQueries: [String]?
        public var groomTaskId: String?
        public var groomArtifactCount: Int64?
        public var lastGroomedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var stats: Pinecone.Nexus.ContextResponse.Stats?

        public init(
            id: String,
            slug: String,
            name: String,
            kind: String,
            createdBy: String,
            isOptimizing: Bool,
            hasSources: Bool,
            isCurating: Bool,
            isImporting: Bool,
            isExploring: Bool,
            isRestoring: Bool,
            isGrooming: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            workspace: String? = nil,
            description: String? = nil,
            guide: String? = nil,
            manifest: Pinecone.Nexus.ContextResponse.Manifest? = nil,
            semanticIndex: String? = nil,
            keywordIndex: String? = nil,
            optimizeTaskId: String? = nil,
            optimizeScore: Double? = nil,
            optimizeIterations: Int64? = nil,
            lastOptimizedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastCuratedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastSourceImportAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            curateTaskId: String? = nil,
            importTaskId: String? = nil,
            exploreTaskId: String? = nil,
            restoreTaskId: String? = nil,
            manifestSuggestion: Pinecone.Nexus.ManifestSuggestion? = nil,
            sampleQueries: [String]? = nil,
            groomTaskId: String? = nil,
            groomArtifactCount: Int64? = nil,
            lastGroomedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            stats: Pinecone.Nexus.ContextResponse.Stats? = nil
        ) {
            self.id = id
            self.slug = slug
            self.name = name
            self.kind = kind
            self.createdBy = createdBy
            self.isOptimizing = isOptimizing
            self.hasSources = hasSources
            self.isCurating = isCurating
            self.isImporting = isImporting
            self.isExploring = isExploring
            self.isRestoring = isRestoring
            self.isGrooming = isGrooming
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.workspace = workspace
            self.description = description
            self.guide = guide
            self.manifest = manifest
            self.semanticIndex = semanticIndex
            self.keywordIndex = keywordIndex
            self.optimizeTaskId = optimizeTaskId
            self.optimizeScore = optimizeScore
            self.optimizeIterations = optimizeIterations
            self.lastOptimizedAt = lastOptimizedAt
            self.lastCuratedAt = lastCuratedAt
            self.lastSourceImportAt = lastSourceImportAt
            self.curateTaskId = curateTaskId
            self.importTaskId = importTaskId
            self.exploreTaskId = exploreTaskId
            self.restoreTaskId = restoreTaskId
            self.manifestSuggestion = manifestSuggestion
            self.sampleQueries = sampleQueries
            self.groomTaskId = groomTaskId
            self.groomArtifactCount = groomArtifactCount
            self.lastGroomedAt = lastGroomedAt
            self.stats = stats
        }
    }
}

extension Pinecone.Nexus.ContextResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Manifest: Hashable, Sendable, JSON.Coded {
        public var curate: Pinecone.Nexus.CurateManifest?
        public var optimize: Pinecone.Nexus.OptimizeManifest?
        public var search: Pinecone.Nexus.SearchManifest?

        public init(curate: Pinecone.Nexus.CurateManifest? = nil, optimize: Pinecone.Nexus.OptimizeManifest? = nil, search: Pinecone.Nexus.SearchManifest? = nil) {
            self.curate = curate
            self.optimize = optimize
            self.search = search
        }
    }
}

extension Pinecone.Nexus.ContextResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stats: Hashable, Sendable, JSON.Coded {
        public var tasksTotal: Int64
        public var tasksActive: Int64
        public var tasksCompleted: Int64
        public var tasksFailed: Int64
        public var tasksCancelled: Int64
        public var tokensTotal: Int64
        public var runtimeSeconds: Int64

        public init(tasksTotal: Int64, tasksActive: Int64, tasksCompleted: Int64, tasksFailed: Int64, tasksCancelled: Int64, tokensTotal: Int64, runtimeSeconds: Int64) {
            self.tasksTotal = tasksTotal
            self.tasksActive = tasksActive
            self.tasksCompleted = tasksCompleted
            self.tasksFailed = tasksFailed
            self.tasksCancelled = tasksCancelled
            self.tokensTotal = tokensTotal
            self.runtimeSeconds = runtimeSeconds
        }
    }
}
