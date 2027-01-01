public import Amazon_Selling_Partner_Tracking_Types

extension Amazon.`Selling Partner`.Tracking {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerTrackingContracts.API

        public init(_ api: AmazonSellingPartnerTrackingContracts.API) { contract = api }
    }
}
