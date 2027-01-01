public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Sandbox_Data

extension Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.API.router)
    }
}
