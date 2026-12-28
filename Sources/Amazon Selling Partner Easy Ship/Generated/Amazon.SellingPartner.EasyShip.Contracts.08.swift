public import Amazon_Selling_Partner_Easy_Ship_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.EasyShip.Path {
    public struct Package: Sendable {
        package let contract: AmazonSellingPartnerEasyShipContracts.API
    }
}

extension Amazon.SellingPartner.EasyShip.Path {
    public var package: Amazon.SellingPartner.EasyShip.Path.Package { .init(contract: contract) }
}

extension Amazon.SellingPartner.EasyShip.Path.Package {
    public func get(amazonOrderId: String, marketplaceId: String) async throws(Amazon.SellingPartner.EasyShip.Failure) -> Amazon.SellingPartner.EasyShip.Package {
        try await self.contract.package.get(AmazonSellingPartnerEasyShipContracts.API.Package.Request.GetQuery(amazonOrderId: amazonOrderId, marketplaceId: marketplaceId)).body
    }

    public func create(
        amazonOrderId: String,
        marketplaceId: String,
        packageDetails: Amazon.SellingPartner.EasyShip.PackageDetails
    ) async throws(Amazon.SellingPartner.EasyShip.Failure) -> Amazon.SellingPartner.EasyShip.Package {
        try await self.contract.package.create(
            AmazonSellingPartnerEasyShipContracts.API.Package.Request.Create(amazonOrderId: amazonOrderId, marketplaceId: marketplaceId, packageDetails: packageDetails)
        ).body
    }

    public func update(
        marketplaceId: String,
        updatePackageDetailsList: [Amazon.SellingPartner.EasyShip.UpdatePackageDetails]
    ) async throws(Amazon.SellingPartner.EasyShip.Failure) -> Amazon.SellingPartner.EasyShip.Packages {
        try await self.contract.package.update(AmazonSellingPartnerEasyShipContracts.API.Package.Request.Update(marketplaceId: marketplaceId, updatePackageDetailsList: updatePackageDetailsList)).body
    }

    public func getReply(
        amazonOrderId: String,
        marketplaceId: String
    ) async throws(Amazon.SellingPartner.EasyShip.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerEasyShipContracts.API.Package.Reply.GetHeaders, Amazon.SellingPartner.EasyShip.Package> {
        try await self.contract.package.get(AmazonSellingPartnerEasyShipContracts.API.Package.Request.GetQuery(amazonOrderId: amazonOrderId, marketplaceId: marketplaceId))
    }

    public func createReply(
        amazonOrderId: String,
        marketplaceId: String,
        packageDetails: Amazon.SellingPartner.EasyShip.PackageDetails
    ) async throws(Amazon.SellingPartner.EasyShip.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerEasyShipContracts.API.Package.Reply.CreateHeaders, Amazon.SellingPartner.EasyShip.Package> {
        try await self.contract.package.create(
            AmazonSellingPartnerEasyShipContracts.API.Package.Request.Create(amazonOrderId: amazonOrderId, marketplaceId: marketplaceId, packageDetails: packageDetails)
        )
    }

    public func updateReply(
        marketplaceId: String,
        updatePackageDetailsList: [Amazon.SellingPartner.EasyShip.UpdatePackageDetails]
    ) async throws(Amazon.SellingPartner.EasyShip.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerEasyShipContracts.API.Package.Reply.UpdateHeaders, Amazon.SellingPartner.EasyShip.Packages> {
        try await self.contract.package.update(AmazonSellingPartnerEasyShipContracts.API.Package.Request.Update(marketplaceId: marketplaceId, updatePackageDetailsList: updatePackageDetailsList))
    }
}
