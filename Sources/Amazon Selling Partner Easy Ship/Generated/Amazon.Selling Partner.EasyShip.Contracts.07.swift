public import Amazon_Selling_Partner_Easy_Ship_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.EasyShip.Path {
    public struct TimeSlot: Sendable {
        package let contract: AmazonSellingPartnerEasyShipContracts.API
    }
}

extension Amazon.`Selling Partner`.EasyShip.Path {
    public var timeSlot: Amazon.`Selling Partner`.EasyShip.Path.TimeSlot { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.EasyShip.Path.TimeSlot {
    public func list(
        marketplaceId: String,
        amazonOrderId: String,
        packageDimensions: Amazon.`Selling Partner`.EasyShip.Dimensions,
        packageWeight: Amazon.`Selling Partner`.EasyShip.Weight
    ) async throws(Amazon.`Selling Partner`.EasyShip.Failure) -> Amazon.`Selling Partner`.EasyShip.ListHandoverSlotsResponse {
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
        packageDimensions: Amazon.`Selling Partner`.EasyShip.Dimensions,
        packageWeight: Amazon.`Selling Partner`.EasyShip.Weight
    ) async throws(Amazon.`Selling Partner`.EasyShip.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerEasyShipContracts.API.TimeSlot.Reply.ListHeaders, Amazon.`Selling Partner`.EasyShip.ListHandoverSlotsResponse>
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
