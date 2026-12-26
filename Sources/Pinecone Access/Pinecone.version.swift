public import IETF_RFC_9110

extension Pinecone {
    public static var version: IETF.RFC.`9110`.Field {
        IETF.RFC.`9110`.Field(name: .init(unchecked: "X-Pinecone-Api-Version"), value: .init(unchecked: "2026-10"))
    }
}
