public import Amazon_Selling_Partner_Merchant_Fulfillment_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.MerchantFulfillment.Path {
    public struct Shipments: Sendable {
        package let contract: AmazonSellingPartnerMerchantFulfillmentContracts.API
    }
}

extension Amazon.SellingPartner.MerchantFulfillment.Path {
    public var shipments: Amazon.SellingPartner.MerchantFulfillment.Path.Shipments { .init(contract: contract) }
}

extension Amazon.SellingPartner.MerchantFulfillment.Path.Shipments {
    public func create(
        shipmentRequestDetails: Amazon.SellingPartner.MerchantFulfillment.ShipmentRequestDetails,
        shippingServiceId: String,
        shippingServiceOfferId: String? = nil,
        hazmatType: AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Request.Create.HazmatType? = nil,
        labelFormatOption: Amazon.SellingPartner.MerchantFulfillment.LabelFormatOptionRequest? = nil,
        shipmentLevelSellerInputsList: [Amazon.SellingPartner.MerchantFulfillment.AdditionalSellerInputs]? = nil
    ) async throws(Amazon.SellingPartner.MerchantFulfillment.Failure) -> Amazon.SellingPartner.MerchantFulfillment.CreateShipmentResponse {
        try await self.contract.shipments.create(
            AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Request.Create(
                shipmentRequestDetails: shipmentRequestDetails,
                shippingServiceId: shippingServiceId,
                shippingServiceOfferId: shippingServiceOfferId,
                hazmatType: hazmatType,
                labelFormatOption: labelFormatOption,
                shipmentLevelSellerInputsList: shipmentLevelSellerInputsList
            )
        ).body
    }

    public func createReply(
        shipmentRequestDetails: Amazon.SellingPartner.MerchantFulfillment.ShipmentRequestDetails,
        shippingServiceId: String,
        shippingServiceOfferId: String? = nil,
        hazmatType: AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Request.Create.HazmatType? = nil,
        labelFormatOption: Amazon.SellingPartner.MerchantFulfillment.LabelFormatOptionRequest? = nil,
        shipmentLevelSellerInputsList: [Amazon.SellingPartner.MerchantFulfillment.AdditionalSellerInputs]? = nil
    ) async throws(Amazon.SellingPartner.MerchantFulfillment.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Reply.CreateHeaders, Amazon.SellingPartner.MerchantFulfillment.CreateShipmentResponse>
    {
        try await self.contract.shipments.create(
            AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Request.Create(
                shipmentRequestDetails: shipmentRequestDetails,
                shippingServiceId: shippingServiceId,
                shippingServiceOfferId: shippingServiceOfferId,
                hazmatType: hazmatType,
                labelFormatOption: labelFormatOption,
                shipmentLevelSellerInputsList: shipmentLevelSellerInputsList
            )
        )
    }
}
