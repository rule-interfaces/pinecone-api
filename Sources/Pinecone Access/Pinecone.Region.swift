extension Pinecone {
    @frozen public enum Region: Hashable, Sendable {
        case us
        case eu
    }
}

extension Pinecone.Region {
    public var host: Pinecone.Host {
        switch self {
        case .us: "prod-1-data.ke.pinecone.io"
        case .eu: "prod-eu-data.ke.pinecone.io"
        }
    }
}
