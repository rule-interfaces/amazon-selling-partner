public import Amazon_Selling_Partner_Easy_Ship_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.EasyShip.Path {
    public struct Package: Sendable {
        package let contract: AmazonSellingPartnerEasyShipContracts.API
    }
}

extension Amazon.`Selling Partner`.EasyShip.Path {
    public var package: Amazon.`Selling Partner`.EasyShip.Path.Package { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.EasyShip.Path.Package {
    public func get(amazonOrderId: String, marketplaceId: String) async throws(Amazon.`Selling Partner`.EasyShip.Failure) -> Amazon.`Selling Partner`.EasyShip.Package {
        try await self.contract.package.get(AmazonSellingPartnerEasyShipContracts.API.Package.Request.GetQuery(amazonOrderId: amazonOrderId, marketplaceId: marketplaceId)).body
    }

    public func create(
        amazonOrderId: String,
        marketplaceId: String,
        packageDetails: Amazon.`Selling Partner`.EasyShip.PackageDetails
    ) async throws(Amazon.`Selling Partner`.EasyShip.Failure) -> Amazon.`Selling Partner`.EasyShip.Package {
        try await self.contract.package.create(
            AmazonSellingPartnerEasyShipContracts.API.Package.Request.Create(amazonOrderId: amazonOrderId, marketplaceId: marketplaceId, packageDetails: packageDetails)
        ).body
    }

    public func update(
        marketplaceId: String,
        updatePackageDetailsList: [Amazon.`Selling Partner`.EasyShip.UpdatePackageDetails]
    ) async throws(Amazon.`Selling Partner`.EasyShip.Failure) -> Amazon.`Selling Partner`.EasyShip.Packages {
        try await self.contract.package.update(AmazonSellingPartnerEasyShipContracts.API.Package.Request.Update(marketplaceId: marketplaceId, updatePackageDetailsList: updatePackageDetailsList)).body
    }

    public func getReply(
        amazonOrderId: String,
        marketplaceId: String
    ) async throws(Amazon.`Selling Partner`.EasyShip.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerEasyShipContracts.API.Package.Reply.GetHeaders, Amazon.`Selling Partner`.EasyShip.Package> {
        try await self.contract.package.get(AmazonSellingPartnerEasyShipContracts.API.Package.Request.GetQuery(amazonOrderId: amazonOrderId, marketplaceId: marketplaceId))
    }

    public func createReply(
        amazonOrderId: String,
        marketplaceId: String,
        packageDetails: Amazon.`Selling Partner`.EasyShip.PackageDetails
    ) async throws(Amazon.`Selling Partner`.EasyShip.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerEasyShipContracts.API.Package.Reply.CreateHeaders, Amazon.`Selling Partner`.EasyShip.Package> {
        try await self.contract.package.create(
            AmazonSellingPartnerEasyShipContracts.API.Package.Request.Create(amazonOrderId: amazonOrderId, marketplaceId: marketplaceId, packageDetails: packageDetails)
        )
    }

    public func updateReply(
        marketplaceId: String,
        updatePackageDetailsList: [Amazon.`Selling Partner`.EasyShip.UpdatePackageDetails]
    ) async throws(Amazon.`Selling Partner`.EasyShip.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerEasyShipContracts.API.Package.Reply.UpdateHeaders, Amazon.`Selling Partner`.EasyShip.Packages> {
        try await self.contract.package.update(AmazonSellingPartnerEasyShipContracts.API.Package.Request.Update(marketplaceId: marketplaceId, updatePackageDetailsList: updatePackageDetailsList))
    }
}
