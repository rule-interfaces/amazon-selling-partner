public import Amazon_Selling_Partner_Vendor_Shipments_Types

extension Amazon.`Selling Partner`.VendorShipments {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerVendorShipmentsContracts.API

        public init(_ api: AmazonSellingPartnerVendorShipmentsContracts.API) { contract = api }
    }
}
