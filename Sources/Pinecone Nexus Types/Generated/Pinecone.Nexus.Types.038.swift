public import JSON

extension Pinecone.Nexus {
    public enum TaskFileListing: Hashable, Sendable, JSON.Coded {
        indirect case archivedFileListing(Pinecone.Nexus.ArchivedFileListing)
        indirect case liveFileListing(Pinecone.Nexus.LiveFileListing)
        case other(JSON)
    }
}

extension Pinecone.Nexus.TaskFileListing {
    public static var coder: Pinecone.Nexus.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Pinecone.Nexus.has(json, ["entries", "total", "offset", "limit"]) {
                    do throws(JSON.Error) {
                        return .archivedFileListing(try Pinecone.Nexus.ArchivedFileListing.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Pinecone.Nexus.has(json, ["entries", "total", "offset", "limit"]) { return .liveFileListing(try Pinecone.Nexus.LiveFileListing.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .archivedFileListing(let value): try Pinecone.Nexus.ArchivedFileListing.coder.json(value)
                case .liveFileListing(let value): try Pinecone.Nexus.LiveFileListing.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
