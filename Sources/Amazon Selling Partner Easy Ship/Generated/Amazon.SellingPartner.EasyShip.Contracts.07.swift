public import Amazon_Selling_Partner_Easy_Ship_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.EasyShip.Path {
    public struct TimeSlot: Sendable {
        package let contract: AmazonSellingPartnerEasyShipContracts.API
    }
}

extension Amazon.SellingPartner.EasyShip.Path {
    public var timeSlot: Amazon.SellingPartner.EasyShip.Path.TimeSlot { .init(contract: contract) }
}

extension Amazon.SellingPartner.EasyShip.Path.TimeSlot {
    public func list(
        marketplaceId: String,
        amazonOrderId: String,
        packageDimensions: Amazon.SellingPartner.EasyShip.Dimensions,
        packageWeight: Amazon.SellingPartner.EasyShip.Weight
    ) async throws(Amazon.SellingPartner.EasyShip.Failure) -> Amazon.SellingPartner.EasyShip.ListHandoverSlotsResponse {
        try await self.contract.timeSlot.list(
            AmazonSellingPartnerEasyShipContracts.API.TimeSlot.Request.List(
                marketplaceId: marketplaceId,
                amazonOrderId: amazonOrderId,
                packageDimensions: packageDimensions,
                packageWeight: packageWeight
            )
        ).body
    }

    public func listReply(
        marketplaceId: String,
        amazonOrderId: String,
        packageDimensions: Amazon.SellingPartner.EasyShip.Dimensions,
        packageWeight: Amazon.SellingPartner.EasyShip.Weight
    ) async throws(Amazon.SellingPartner.EasyShip.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerEasyShipContracts.API.TimeSlot.Reply.ListHeaders, Amazon.SellingPartner.EasyShip.ListHandoverSlotsResponse>
    {
        try await self.contract.timeSlot.list(
            AmazonSellingPartnerEasyShipContracts.API.TimeSlot.Request.List(
                marketplaceId: marketplaceId,
                amazonOrderId: amazonOrderId,
                packageDimensions: packageDimensions,
                packageWeight: packageWeight
            )
        )
    }
}
