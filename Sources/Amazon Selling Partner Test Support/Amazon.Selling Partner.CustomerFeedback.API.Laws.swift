public import Amazon_Selling_Partner_Customer_Feedback

extension Amazon.`Selling Partner`.CustomerFeedback.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.CustomerFeedback.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.CustomerFeedback.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.CustomerFeedback.API.router)
    }
}
