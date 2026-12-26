#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110
    public import Pinecone_Access

    extension Pinecone {
        public static func origin() throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://api.pinecone.io")
        }

        public static func origin(of host: Pinecone.Host) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://\(host)")
        }

        public static func origin(in region: Pinecone.Region) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://\(region.host)")
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            key: Pinecone.Key,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            versioned(client.origin(origin))
                .header(IETF.RFC.`9110`.Field(name: Pinecone.Key.field, value: try .init(key.description)))
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            token: Pinecone.Token,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: token.description)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return try versioned(client.origin(origin)).bearer(bearer)
        }

        private static func versioned(_ client: HTTP.Client) -> HTTP.Client {
            client.header(Pinecone.version)
        }
    }
#endif
