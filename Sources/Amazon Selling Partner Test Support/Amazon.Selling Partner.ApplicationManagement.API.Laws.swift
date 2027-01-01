public import Amazon_Selling_Partner_Application_Management

extension Amazon.`Selling Partner`.ApplicationManagement.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.ApplicationManagement.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.ApplicationManagement.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.ApplicationManagement.API.router)
    }
}
