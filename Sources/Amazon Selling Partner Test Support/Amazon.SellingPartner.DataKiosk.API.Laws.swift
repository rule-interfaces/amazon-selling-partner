public import Amazon_Selling_Partner_Data_Kiosk

extension Amazon.SellingPartner.DataKiosk.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.DataKiosk.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.DataKiosk.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.DataKiosk.API.router)
    }
}
