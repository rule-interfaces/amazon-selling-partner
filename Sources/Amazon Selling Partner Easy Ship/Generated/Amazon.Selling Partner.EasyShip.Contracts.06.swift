public import Amazon_Selling_Partner_Easy_Ship_Types

extension Amazon.`Selling Partner`.EasyShip {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerEasyShipContracts.API

        public init(_ api: AmazonSellingPartnerEasyShipContracts.API) { contract = api }
    }
}
