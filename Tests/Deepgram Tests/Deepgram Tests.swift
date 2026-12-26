#if HTTPClient
    import Byte
    import Deepgram
    import Deepgram_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Deepgram Tests` {}

    extension `Deepgram Tests` {
        private static func sent(
            token: Deepgram.Token? = nil,
            _ call: (Deepgram.Path) async throws -> Void
        ) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: [])
            }
            let client = try token.map { try Deepgram.client(token: $0, over: network) } ?? Deepgram.client(key: "key", over: network)
            do {
                try await call(Deepgram.Path(Deepgram.API(over: client)))
            } catch {}
            return try #require(asked.withLock { $0.first })
        }

        private static func text(_ content: [Byte]?) -> Swift.String {
            Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
        }

        @Test
        func `a transcription of an address sends a whole request, with the key`() async throws {
            let request = try await Self.sent { deepgram in
                _ = try await deepgram.v1.listen.transcribeURL(.init(smartFormat: true), .init(url: .init(text: "https://example.com/a.wav")))
            }

            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.deepgram.com/v1/listen?smart_format=true")
            #expect(request.headers[.authorization].map(\.text) == ["Token key"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Self.text(request.content) == #"{"url":"https://example.com/a.wav"}"#)
        }

        @Test
        func `a transcription of a file sends its bytes, with one content type`() async throws {
            let request = try await Self.sent { deepgram in
                _ = try await deepgram.v1.listen.transcribeFile(.init(), "RIFF".utf8.map(Byte.init(bitPattern:)))
            }

            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.deepgram.com/v1/listen")
            #expect(request.headers[.contentType].map(\.text) == ["application/octet-stream"])
            #expect(Self.text(request.content) == "RIFF")
        }

        @Test
        func `a temporary token is sent as a bearer`() async throws {
            let request = try await Self.sent(token: "jwt") { deepgram in
                _ = try await deepgram.v1.projects.list()
            }

            #expect(request.headers[.authorization].map(\.text) == ["Bearer jwt"])
        }

        @Test
        func `the think models are asked of the agent's host`() async throws {
            let request = try await Self.sent { deepgram in
                _ = try await deepgram.v1.agent.settings.think.models.list()
            }

            #expect(request.target.reference == "https://agent.deepgram.com/v1/agent/settings/think/models")
            #expect(request.headers[.authorization].map(\.text) == ["Token key"])
        }
    }
#endif
