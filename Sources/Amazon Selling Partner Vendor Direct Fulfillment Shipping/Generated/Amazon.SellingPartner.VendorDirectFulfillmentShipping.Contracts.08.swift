public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_Types

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API

        public init(_ api: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API) { contract = api }
    }
}
