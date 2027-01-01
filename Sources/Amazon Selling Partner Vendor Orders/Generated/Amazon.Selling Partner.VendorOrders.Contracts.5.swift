public import Amazon_Selling_Partner_Vendor_Orders_Types

extension Amazon.`Selling Partner`.VendorOrders {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerVendorOrdersContracts.API

        public init(_ api: AmazonSellingPartnerVendorOrdersContracts.API) { contract = api }
    }
}
