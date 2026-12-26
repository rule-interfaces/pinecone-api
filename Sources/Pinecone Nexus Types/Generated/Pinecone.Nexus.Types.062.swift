public import JSON

extension Pinecone.Nexus {
    public enum TaskOutput: Hashable, Sendable, JSON.Coded {
        indirect case searchTurnCompletedOutput(Pinecone.Nexus.SearchTurnCompletedOutput)
        indirect case searchCcTurnCompletedOutput(Pinecone.Nexus.SearchCcTurnCompletedOutput)
        indirect case searchTurnFailedOutput(Pinecone.Nexus.SearchTurnFailedOutput)
        indirect case packRunningOutput(Pinecone.Nexus.PackRunningOutput)
        indirect case packCompletedOutput(Pinecone.Nexus.PackCompletedOutput)
        indirect case restoreRunningOutput(Pinecone.Nexus.RestoreRunningOutput)
        indirect case restoreCompletedOutput(Pinecone.Nexus.RestoreCompletedOutput)
        indirect case optimizeResultOutput(Pinecone.Nexus.OptimizeResultOutput)
        indirect case optimizeNoopOutput(Pinecone.Nexus.OptimizeNoopOutput)
        indirect case groomMetricsOutput(Pinecone.Nexus.GroomMetricsOutput)
        indirect case curateRunOutput(Pinecone.Nexus.CurateRunOutput)
        indirect case curateManifestTuneOutput(Pinecone.Nexus.CurateManifestTuneOutput)
        indirect case curateNoopOutput(Pinecone.Nexus.CurateNoopOutput)
        indirect case exploreOutput(Pinecone.Nexus.ExploreOutput)
        indirect case profileEstimateOutput(Pinecone.Nexus.ProfileEstimateOutput)
        indirect case profileEmptyOutput(Pinecone.Nexus.ProfileEmptyOutput)
        indirect case importOutput(Pinecone.Nexus.ImportOutput)
        indirect case statusErrorOutput(Pinecone.Nexus.StatusErrorOutput)
        indirect case stateFailedOutput(Pinecone.Nexus.StateFailedOutput)
        indirect case errorOutput(Pinecone.Nexus.ErrorOutput)
        indirect case otherValue(JSON)
        case other(JSON)
    }
}

extension Pinecone.Nexus.TaskOutput {
    public static var coder: Pinecone.Nexus.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject
                    && Pinecone.Nexus.has(
                        json,
                        [
                            "status",
                            "budget",
                            "batches_staged",
                            "batches_consumed",
                            "facts_distilled",
                            "facts_added",
                            "facts_merged",
                            "facts_dropped_untyped",
                            "edges_added",
                            "artifacts_pruned",
                            "artifact_files_written",
                            "artifact_files_deleted",
                            "artifact_count",
                            "artifact_bytes",
                            "duration_ms",
                        ]
                    )
                {
                    return .groomMetricsOutput(try Pinecone.Nexus.GroomMetricsOutput.coder.parse(json: json))
                }
                if json.isObject
                    && Pinecone.Nexus.has(
                        json,
                        [
                            "state",
                            "pack_filename",
                            "pack_size",
                            "target_context_id",
                            "target_slug",
                            "sources_staged",
                            "knowledge_staged",
                            "manifest_set",
                            "corpus_groups_set",
                            "sample_queries",
                            "started_at",
                            "completed_at",
                        ]
                    )
                {
                    return .restoreCompletedOutput(try Pinecone.Nexus.RestoreCompletedOutput.coder.parse(json: json))
                }
                if json.isObject
                    && Pinecone.Nexus.has(
                        json,
                        ["status", "best_score", "best_iteration", "best_latency_ok", "total_iterations", "pass_rate_threshold", "elapsed_seconds", "usage", "models", "manifest", "changed_legs"]
                    )
                {
                    return .optimizeResultOutput(try Pinecone.Nexus.OptimizeResultOutput.coder.parse(json: json))
                }
                if json.isObject
                    && Pinecone.Nexus.has(
                        json,
                        ["state", "pack_filename", "pack_size", "sources_files", "knowledge_files", "traces_included", "traces_files", "corpus_groups_included", "started_at", "completed_at"]
                    )
                {
                    return .packCompletedOutput(try Pinecone.Nexus.PackCompletedOutput.coder.parse(json: json))
                }
                if json.isObject
                    && Pinecone.Nexus.has(json, ["status", "flipped", "versioned", "mode", "scope", "images_skipped_no_vision", "sources_skipped_unreadable", "usage", "sample_queries", "delta"])
                {
                    return .curateRunOutput(try Pinecone.Nexus.CurateRunOutput.coder.parse(json: json))
                }
                if json.isObject
                    && Pinecone.Nexus.has(json, ["status", "imported_items", "output_files", "failed", "skipped", "skipped_items", "manifest_sample", "manifest_truncated", "manifest_file"])
                {
                    return .importOutput(try Pinecone.Nexus.ImportOutput.coder.parse(json: json))
                }
                if json.isObject && Pinecone.Nexus.has(json, ["status", "query_id", "answer", "citations", "latency_ms", "steps"]) {
                    return .searchCcTurnCompletedOutput(try Pinecone.Nexus.SearchCcTurnCompletedOutput.coder.parse(json: json))
                }
                if json.isObject && Pinecone.Nexus.has(json, ["status", "flipped", "versioned", "mode", "usage", "delta"]) {
                    return .curateManifestTuneOutput(try Pinecone.Nexus.CurateManifestTuneOutput.coder.parse(json: json))
                }
                if json.isObject && Pinecone.Nexus.has(json, ["status", "flipped", "versioned", "mode", "scope", "delta"]) {
                    return .curateNoopOutput(try Pinecone.Nexus.CurateNoopOutput.coder.parse(json: json))
                }
                if json.isObject && Pinecone.Nexus.has(json, ["status", "matches", "none", "guide", "models", "usage"]) {
                    return .exploreOutput(try Pinecone.Nexus.ExploreOutput.coder.parse(json: json))
                }
                if json.isObject && Pinecone.Nexus.has(json, ["status", "query_id", "answer", "citations", "latency_ms"]) {
                    return .searchTurnCompletedOutput(try Pinecone.Nexus.SearchTurnCompletedOutput.coder.parse(json: json))
                }
                if json.isObject && Pinecone.Nexus.has(json, ["state", "g", "density", "cost", "sampling"]) {
                    return .profileEstimateOutput(try Pinecone.Nexus.ProfileEstimateOutput.coder.parse(json: json))
                }
                if json.isObject && Pinecone.Nexus.has(json, ["status", "reason", "candidate_queries", "problems"]) {
                    return .optimizeNoopOutput(try Pinecone.Nexus.OptimizeNoopOutput.coder.parse(json: json))
                }
                if json.isObject && Pinecone.Nexus.has(json, ["status", "query_id", "error"]) { return .searchTurnFailedOutput(try Pinecone.Nexus.SearchTurnFailedOutput.coder.parse(json: json)) }
                if json.isObject && Pinecone.Nexus.has(json, ["state", "slug"]) { return .packRunningOutput(try Pinecone.Nexus.PackRunningOutput.coder.parse(json: json)) }
                if json.isObject && Pinecone.Nexus.has(json, ["state", "reason"]) { return .profileEmptyOutput(try Pinecone.Nexus.ProfileEmptyOutput.coder.parse(json: json)) }
                if json.isObject && Pinecone.Nexus.has(json, ["status", "error"]) { return .statusErrorOutput(try Pinecone.Nexus.StatusErrorOutput.coder.parse(json: json)) }
                if json.isObject && Pinecone.Nexus.has(json, ["state", "error"]) { return .stateFailedOutput(try Pinecone.Nexus.StateFailedOutput.coder.parse(json: json)) }
                if json.isObject && Pinecone.Nexus.has(json, ["state"]) { return .restoreRunningOutput(try Pinecone.Nexus.RestoreRunningOutput.coder.parse(json: json)) }
                if json.isObject && Pinecone.Nexus.has(json, ["error"]) { return .errorOutput(try Pinecone.Nexus.ErrorOutput.coder.parse(json: json)) }
                if json.isObject { return .otherValue(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .searchTurnCompletedOutput(let value): try Pinecone.Nexus.SearchTurnCompletedOutput.coder.json(value)
                case .searchCcTurnCompletedOutput(let value): try Pinecone.Nexus.SearchCcTurnCompletedOutput.coder.json(value)
                case .searchTurnFailedOutput(let value): try Pinecone.Nexus.SearchTurnFailedOutput.coder.json(value)
                case .packRunningOutput(let value): try Pinecone.Nexus.PackRunningOutput.coder.json(value)
                case .packCompletedOutput(let value): try Pinecone.Nexus.PackCompletedOutput.coder.json(value)
                case .restoreRunningOutput(let value): try Pinecone.Nexus.RestoreRunningOutput.coder.json(value)
                case .restoreCompletedOutput(let value): try Pinecone.Nexus.RestoreCompletedOutput.coder.json(value)
                case .optimizeResultOutput(let value): try Pinecone.Nexus.OptimizeResultOutput.coder.json(value)
                case .optimizeNoopOutput(let value): try Pinecone.Nexus.OptimizeNoopOutput.coder.json(value)
                case .groomMetricsOutput(let value): try Pinecone.Nexus.GroomMetricsOutput.coder.json(value)
                case .curateRunOutput(let value): try Pinecone.Nexus.CurateRunOutput.coder.json(value)
                case .curateManifestTuneOutput(let value): try Pinecone.Nexus.CurateManifestTuneOutput.coder.json(value)
                case .curateNoopOutput(let value): try Pinecone.Nexus.CurateNoopOutput.coder.json(value)
                case .exploreOutput(let value): try Pinecone.Nexus.ExploreOutput.coder.json(value)
                case .profileEstimateOutput(let value): try Pinecone.Nexus.ProfileEstimateOutput.coder.json(value)
                case .profileEmptyOutput(let value): try Pinecone.Nexus.ProfileEmptyOutput.coder.json(value)
                case .importOutput(let value): try Pinecone.Nexus.ImportOutput.coder.json(value)
                case .statusErrorOutput(let value): try Pinecone.Nexus.StatusErrorOutput.coder.json(value)
                case .stateFailedOutput(let value): try Pinecone.Nexus.StateFailedOutput.coder.json(value)
                case .errorOutput(let value): try Pinecone.Nexus.ErrorOutput.coder.json(value)
                case .otherValue(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
