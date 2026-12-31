public import JSON

extension Pinecone.Nexus {
    public enum TaskInput: Hashable, Sendable, JSON.Coded {
        indirect case searchInput(Pinecone.Nexus.SearchInput)
        indirect case curateInput(Pinecone.Nexus.CurateInput)
        indirect case any(Pinecone.Nexus.ImportInput)
        indirect case packInput(Pinecone.Nexus.PackInput)
        indirect case restoreInput(Pinecone.Nexus.RestoreInput)
        indirect case exploreInput(Pinecone.Nexus.ExploreInput)
        indirect case profileInput(Pinecone.Nexus.ProfileInput)
        indirect case optimizeInput(Pinecone.Nexus.OptimizeInput)
        indirect case groomInput(Pinecone.Nexus.GroomInput)
        case other(JSON)
    }
}

extension Pinecone.Nexus.TaskInput {
    public static var coder: Pinecone.Nexus.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Pinecone.Nexus.has(json, ["session_id", "query_id", "ask", "messages", "models", "tools", "scope", "turn_timeout_seconds"]) {
                    return .searchInput(try Pinecone.Nexus.SearchInput.coder.parse(json: json))
                }
                if json.isObject && Pinecone.Nexus.has(json, ["pack_key", "pack_filename", "target_context_id", "target_slug", "target_name"]) {
                    return .restoreInput(try Pinecone.Nexus.RestoreInput.coder.parse(json: json))
                }
                if json.isObject && Pinecone.Nexus.has(json, ["trigger", "force", "scope"]) { return .curateInput(try Pinecone.Nexus.CurateInput.coder.parse(json: json)) }
                if json.isObject && Pinecone.Nexus.has(json, ["include_traces", "slug", "context_id"]) { return .packInput(try Pinecone.Nexus.PackInput.coder.parse(json: json)) }
                if json.isObject && Pinecone.Nexus.has(json, ["guide", "trigger"]) { return .exploreInput(try Pinecone.Nexus.ExploreInput.coder.parse(json: json)) }
                if json.isObject && Pinecone.Nexus.has(json, ["manifest", "trigger"]) { return .profileInput(try Pinecone.Nexus.ProfileInput.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .any(try Pinecone.Nexus.ImportInput.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .optimizeInput(try Pinecone.Nexus.OptimizeInput.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .groomInput(try Pinecone.Nexus.GroomInput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .searchInput(let value): try Pinecone.Nexus.SearchInput.coder.json(value)
                case .curateInput(let value): try Pinecone.Nexus.CurateInput.coder.json(value)
                case .any(let value): try Pinecone.Nexus.ImportInput.coder.json(value)
                case .packInput(let value): try Pinecone.Nexus.PackInput.coder.json(value)
                case .restoreInput(let value): try Pinecone.Nexus.RestoreInput.coder.json(value)
                case .exploreInput(let value): try Pinecone.Nexus.ExploreInput.coder.json(value)
                case .profileInput(let value): try Pinecone.Nexus.ProfileInput.coder.json(value)
                case .optimizeInput(let value): try Pinecone.Nexus.OptimizeInput.coder.json(value)
                case .groomInput(let value): try Pinecone.Nexus.GroomInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
