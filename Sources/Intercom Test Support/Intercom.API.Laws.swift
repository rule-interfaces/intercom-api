public import Intercom

extension Intercom.API {
    public enum Laws {}
}

extension Intercom.API.Laws {
    public static func reads(_ call: Intercom.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Intercom.API.router)
    }
}
