public import Amazon_Selling_Partner_Application_Management

extension Amazon.SellingPartner.ApplicationManagement.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.ApplicationManagement.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.ApplicationManagement.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.ApplicationManagement.API.router)
    }
}
