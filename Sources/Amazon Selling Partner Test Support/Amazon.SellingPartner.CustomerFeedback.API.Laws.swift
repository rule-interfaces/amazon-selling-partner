public import Amazon_Selling_Partner_Customer_Feedback

extension Amazon.SellingPartner.CustomerFeedback.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.CustomerFeedback.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.CustomerFeedback.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.CustomerFeedback.API.router)
    }
}
