public import Google_Firestore

extension Google.Firestore.API {
    public enum Laws {}
}

extension Google.Firestore.API.Laws {
    public static func reads(_ call: Google.Firestore.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Firestore.API.router)
    }
}
