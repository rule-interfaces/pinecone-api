#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Pinecone_Access
    import Pinecone_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Origins`() {
            let host: Pinecone.Host = "movies-abc.svc.pinecone.io"
            Self.record("Pinecone.origin()", expected: 1) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Pinecone.origin())
                } catch {}
            }
            Self.record("Pinecone.origin(of:)", expected: 3) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Pinecone.origin(of: host))
                } catch {}
            }
            Self.record("Pinecone.origin(in:)", expected: 3) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Pinecone.origin(in: .eu))
                } catch {}
            }
        }

        @Test
        func `Client with a key or a token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://api.pinecone.io")
            let key: Pinecone.Key = "key"
            let token: Pinecone.Token = "token"
            Self.record("Pinecone.client(at:key:over:)", expected: 12) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Pinecone.client(at: origin, key: key, over: network))
                } catch {}
            }
            Self.record("Pinecone.client(at:token:over:)", expected: 12) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Pinecone.client(at: origin, token: token, over: network))
                } catch {}
            }
        }
    }
#endif
