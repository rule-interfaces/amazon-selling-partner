public import Amazon_Selling_Partner_Data_Kiosk

extension Amazon.`Selling Partner`.DataKiosk.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.DataKiosk.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.DataKiosk.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.DataKiosk.API.router)
    }
}
