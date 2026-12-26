public import Pinecone_Index

extension Pinecone.Index.API {
    public enum Laws {}
}

extension Pinecone.Index.API.Laws {
    public static func reads(_ call: Pinecone.Index.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Pinecone.Index.API.router)
    }
}
