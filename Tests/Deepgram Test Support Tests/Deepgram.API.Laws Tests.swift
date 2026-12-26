import Deepgram
import Deepgram_Test_Support
import Testing

@Suite struct `Deepgram.API.Laws Tests` {}

extension `Deepgram.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Deepgram.API.Call = .v1(.projects(.delete(.init(projectId: "p1"))))
        let api = Deepgram.API(sending: { request in
            guard request.target.reference == "/v1/projects/p1" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"message":"deleted"}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Deepgram.API.router.request(for: call).target.reference == "/v1/projects/p1")
        #expect(try Deepgram.API.Laws.reads(call))
        #expect(try await Deepgram.Path(api).v1.project("p1").delete().message == "deleted")
    }
}
