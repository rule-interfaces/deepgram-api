import Byte
import Deepgram
import Deepgram_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing

@Suite struct `Deepgram.API Tests` {}

extension `Deepgram.API Tests` {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String) -> Deepgram.Path {
        Deepgram.Path(
            Deepgram.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `the reply of speech is given as the audio's bytes`() async throws {
        let deepgram = Self.answering(.ok, "RIFF")

        #expect(try await Self.text(deepgram.v1.speak.generate(.init(), .init(text: "Hello"))) == "RIFF")
    }

    @Test
    func `a transcript and an accepted callback are told apart`() async throws {
        let accepted = Self.answering(.ok, #"{"request_id":"2c4d1f44-4f7b-4b2f-9f6e-7b5b4f5a1234"}"#)
        let reply = try await accepted.v1.listen.transcribeFile(.init(callback: "https://example.com"), "RIFF".utf8.map(Byte.init(bitPattern:)))

        guard case .listenV1AcceptedResponse = reply else {
            Issue.record("read as a transcript")
            return
        }
    }

    @Test(
        arguments: [
            (#"{"err_code":"Bad Request","err_msg":"no url","request_id":"a"}"#, "Bad Request", "no url"),
            (#"{"category":"INVALID","message":"no url","details":"d","request_id":"a"}"#, "INVALID", "no url"),
            ("Bad Gateway", nil, "Bad Gateway"),
        ] as [(Swift.String, Swift.String?, Swift.String?)]
    )
    func `a refusal gives Deepgram's code and words`(body: Swift.String, code: Swift.String?, reason: Swift.String?) async {
        let deepgram = Self.answering(.badRequest, body)

        await #expect(throws: Deepgram.Failure.refused(.badRequest, code: code, reason: reason)) {
            _ = try await deepgram.v1.projects.list()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Deepgram.Failure.refused(.badRequest, code: "Bad Request", reason: "no url")
        var response = HTTP.Router.Response(status: .ok)
        try Deepgram.Failure.refusal.serialize(failure, into: &response)

        #expect(try Deepgram.Failure.refusal.parse(&response) == failure)
    }

    @Test
    func `the grant of a token is read`() async throws {
        let deepgram = Self.answering(.ok, #"{"access_token":"jwt","expires_in":30}"#)
        let grant = try await deepgram.v1.auth.grant.create(ttlSeconds: 30)

        #expect(grant.accessToken == "jwt")
        #expect(grant.expiresIn == 30)
    }

    @Test
    func `a key and a token from text are those written as literals`() {
        let text = "secret"
        #expect(Deepgram.Key(text) == "secret")
        #expect(Deepgram.Token(text) == "secret")
    }
}
