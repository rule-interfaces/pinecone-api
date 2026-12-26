public import Pinecone

extension Pinecone.API {
    public enum Laws {}
}

extension Pinecone.API.Laws {
    public static func reads(_ call: Pinecone.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Pinecone.API.router)
    }
}
