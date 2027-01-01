public import Amazon_Selling_Partner_Easy_Ship_Types

extension Amazon.`Selling Partner`.EasyShip.Path {
    public struct Packages: Sendable {
        package let contract: AmazonSellingPartnerEasyShipContracts.API
    }
}

extension Amazon.`Selling Partner`.EasyShip.Path {
    public var packages: Amazon.`Selling Partner`.EasyShip.Path.Packages { .init(contract: contract) }
}
