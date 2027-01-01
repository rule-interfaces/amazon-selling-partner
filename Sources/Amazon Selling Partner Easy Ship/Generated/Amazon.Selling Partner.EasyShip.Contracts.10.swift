public import Amazon_Selling_Partner_Easy_Ship_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.EasyShip.Path.Packages {
    public struct Bulk: Sendable {
        package let contract: AmazonSellingPartnerEasyShipContracts.API
    }
}

extension Amazon.`Selling Partner`.EasyShip.Path.Packages {
    public var bulk: Amazon.`Selling Partner`.EasyShip.Path.Packages.Bulk { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.EasyShip.Path.Packages.Bulk {
    public func create(
        marketplaceId: String,
        orderScheduleDetailsList: [Amazon.`Selling Partner`.EasyShip.OrderScheduleDetails],
        labelFormat: AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Request.Create.LabelFormat
    ) async throws(Amazon.`Selling Partner`.EasyShip.Failure) -> Amazon.`Selling Partner`.EasyShip.CreateScheduledPackagesResponse {
        try await self.contract.packages.bulk.create(
            AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Request.Create(marketplaceId: marketplaceId, orderScheduleDetailsList: orderScheduleDetailsList, labelFormat: labelFormat)
        ).body
    }

    public func createReply(
        marketplaceId: String,
        orderScheduleDetailsList: [Amazon.`Selling Partner`.EasyShip.OrderScheduleDetails],
        labelFormat: AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Request.Create.LabelFormat
    ) async throws(Amazon.`Selling Partner`.EasyShip.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Reply.CreateHeaders, Amazon.`Selling Partner`.EasyShip.CreateScheduledPackagesResponse>
    {
        try await self.contract.packages.bulk.create(
            AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Request.Create(marketplaceId: marketplaceId, orderScheduleDetailsList: orderScheduleDetailsList, labelFormat: labelFormat)
        )
    }
}
