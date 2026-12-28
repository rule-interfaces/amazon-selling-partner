public import Amazon_Selling_Partner_Easy_Ship_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.EasyShip.Path.Packages {
    public struct Bulk: Sendable {
        package let contract: AmazonSellingPartnerEasyShipContracts.API
    }
}

extension Amazon.SellingPartner.EasyShip.Path.Packages {
    public var bulk: Amazon.SellingPartner.EasyShip.Path.Packages.Bulk { .init(contract: contract) }
}

extension Amazon.SellingPartner.EasyShip.Path.Packages.Bulk {
    public func create(
        marketplaceId: String,
        orderScheduleDetailsList: [Amazon.SellingPartner.EasyShip.OrderScheduleDetails],
        labelFormat: AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Request.Create.LabelFormat
    ) async throws(Amazon.SellingPartner.EasyShip.Failure) -> Amazon.SellingPartner.EasyShip.CreateScheduledPackagesResponse {
        try await self.contract.packages.bulk.create(
            AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Request.Create(marketplaceId: marketplaceId, orderScheduleDetailsList: orderScheduleDetailsList, labelFormat: labelFormat)
        ).body
    }

    public func createReply(
        marketplaceId: String,
        orderScheduleDetailsList: [Amazon.SellingPartner.EasyShip.OrderScheduleDetails],
        labelFormat: AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Request.Create.LabelFormat
    ) async throws(Amazon.SellingPartner.EasyShip.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Reply.CreateHeaders, Amazon.SellingPartner.EasyShip.CreateScheduledPackagesResponse>
    {
        try await self.contract.packages.bulk.create(
            AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Request.Create(marketplaceId: marketplaceId, orderScheduleDetailsList: orderScheduleDetailsList, labelFormat: labelFormat)
        )
    }
}
