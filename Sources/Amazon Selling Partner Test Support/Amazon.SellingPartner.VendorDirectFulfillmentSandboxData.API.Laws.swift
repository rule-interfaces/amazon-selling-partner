public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Sandbox_Data

extension Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.API.router)
    }
}
