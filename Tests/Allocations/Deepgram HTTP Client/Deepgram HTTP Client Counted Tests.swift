#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Deepgram
    import Deepgram_HTTP_Client
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `The origin`() {
            Self.record("Deepgram.origin", expected: 0) {
                Benchmark.consume(Deepgram.origin)
            }
        }

        @Test
        func `Client with the key`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let key: Deepgram.Key = "key"
            Self.record("Deepgram.client(key:over:)", expected: 12) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Deepgram.client(key: key, over: network))
                } catch {}
            }
        }

        @Test
        func `Client with a temporary token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let token: Deepgram.Token = "token"
            Self.record("Deepgram.client(token:over:)", expected: 12) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Deepgram.client(token: token, over: network))
                } catch {}
            }
        }
    }
#endif
