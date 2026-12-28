public import Amazon_Selling_Partner_Vendor_Orders_Types

extension Amazon.SellingPartner.VendorOrders {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerVendorOrdersContracts.API

        public init(_ api: AmazonSellingPartnerVendorOrdersContracts.API) { contract = api }
    }
}
