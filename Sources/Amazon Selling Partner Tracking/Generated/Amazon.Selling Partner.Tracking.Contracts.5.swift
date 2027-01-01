public import Amazon_Selling_Partner_Tracking_Types

extension Amazon.`Selling Partner`.Tracking.Path {
    public struct Shipments: Sendable {
        package let contract: AmazonSellingPartnerTrackingContracts.API
    }
}

extension Amazon.`Selling Partner`.Tracking.Path {
    public var shipments: Amazon.`Selling Partner`.Tracking.Path.Shipments { .init(contract: contract) }
}
