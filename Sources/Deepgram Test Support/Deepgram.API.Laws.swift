public import Deepgram

extension Deepgram.API {
    public enum Laws {}
}

extension Deepgram.API.Laws {
    public static func reads(_ call: Deepgram.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Deepgram.API.router)
    }
}
