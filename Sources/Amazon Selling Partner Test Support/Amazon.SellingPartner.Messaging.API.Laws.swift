public import Amazon_Selling_Partner_Messaging

extension Amazon.SellingPartner.Messaging.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.Messaging.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.Messaging.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.Messaging.API.router)
    }
}
