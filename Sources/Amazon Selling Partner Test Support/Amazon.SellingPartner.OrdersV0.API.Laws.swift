public import Amazon_Selling_Partner_Orders_V0

extension Amazon.SellingPartner.OrdersV0.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.OrdersV0.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.OrdersV0.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.OrdersV0.API.router)
    }
}
