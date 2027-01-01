public import Amazon_Selling_Partner_Product_Fees

extension Amazon.`Selling Partner`.ProductFees.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.ProductFees.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.ProductFees.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.ProductFees.API.router)
    }
}
