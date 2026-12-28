#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110
    public import Intercom

    extension Intercom {
        public static func origin(of region: Intercom.Region) -> IETF.RFC.`3986`.URI {
            switch region {
            case .unitedStates: IETF.RFC.`3986`.URI(unchecked: "https://api.intercom.io")
            case .europe: IETF.RFC.`3986`.URI(unchecked: "https://api.eu.intercom.io")
            case .australia: IETF.RFC.`3986`.URI(unchecked: "https://api.au.intercom.io")
            }
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            token: Intercom.Token,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: token.description)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            let json = IETF.RFC.`9110`.Field(name: .accept, value: try .init("application/json"))
            let octets = IETF.RFC.`9110`.Field(name: .accept, value: try .init("application/octet-stream"))
            return
                try client
                .origin(origin)
                .header(IETF.RFC.`9110`.Field(name: Intercom.Version.field, value: try .init(Intercom.Version.described.rawValue)))
                .prepared { request throws(HTTP.Client.Error) in
                    guard request.headers[.accept].isEmpty else { return request }
                    var request = request
                    request.headers.append(request.target.reference?.contains("/download/") == true ? octets : json)
                    return request
                }
                .bearer(bearer)
        }
    }
#endif
