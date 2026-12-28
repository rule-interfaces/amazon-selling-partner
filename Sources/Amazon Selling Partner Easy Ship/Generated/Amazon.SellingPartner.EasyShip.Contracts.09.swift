public import Amazon_Selling_Partner_Easy_Ship_Types

extension Amazon.SellingPartner.EasyShip.Path {
    public struct Packages: Sendable {
        package let contract: AmazonSellingPartnerEasyShipContracts.API
    }
}

extension Amazon.SellingPartner.EasyShip.Path {
    public var packages: Amazon.SellingPartner.EasyShip.Path.Packages { .init(contract: contract) }
}
