#if HTTPClient
    public import Deepgram
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110

    extension Deepgram {
        public static var origin: IETF.RFC.`3986`.URI { IETF.RFC.`3986`.URI(unchecked: "https://api.deepgram.com") }

        private static var others: [IETF.RFC.`3986`.URI] { Deepgram.origins.map { IETF.RFC.`3986`.URI(unchecked: $0) } }

        public static func client(key: Deepgram.Key, over client: HTTP.Client) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            client
                .origin(Deepgram.origin, and: Deepgram.others)
                .header(IETF.RFC.`9110`.Field(name: .authorization, value: try .init("Token \(key)")))
        }

        public static func client(token: Deepgram.Token, over client: HTTP.Client) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: token.description)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return
                try client
                .origin(Deepgram.origin, and: Deepgram.others)
                .bearer(bearer)
        }
    }
#endif
