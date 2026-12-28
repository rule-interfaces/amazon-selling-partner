public import Amazon_Selling_Partner_Tracking_Types

extension Amazon.SellingPartner.Tracking.Path {
    public struct Shipments: Sendable {
        package let contract: AmazonSellingPartnerTrackingContracts.API
    }
}

extension Amazon.SellingPartner.Tracking.Path {
    public var shipments: Amazon.SellingPartner.Tracking.Path.Shipments { .init(contract: contract) }
}
