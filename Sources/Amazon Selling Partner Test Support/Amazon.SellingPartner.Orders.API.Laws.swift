public import Amazon_Selling_Partner_Orders

extension Amazon.SellingPartner.Orders.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.Orders.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.Orders.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.Orders.API.router)
    }
}
