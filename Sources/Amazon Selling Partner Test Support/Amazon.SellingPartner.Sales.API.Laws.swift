public import Amazon_Selling_Partner_Sales

extension Amazon.SellingPartner.Sales.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.Sales.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.Sales.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.Sales.API.router)
    }
}
