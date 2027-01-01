public import Amazon_Selling_Partner_Uploads

extension Amazon.`Selling Partner`.Uploads.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.Uploads.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.Uploads.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.Uploads.API.router)
    }
}
