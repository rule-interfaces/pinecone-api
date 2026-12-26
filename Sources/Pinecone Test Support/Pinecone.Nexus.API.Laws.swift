public import Pinecone_Nexus

extension Pinecone.Nexus.API {
    public enum Laws {}
}

extension Pinecone.Nexus.API.Laws {
    public static func reads(_ call: Pinecone.Nexus.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Pinecone.Nexus.API.router)
    }
}
