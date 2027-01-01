public import Amazon_Selling_Partner_Fulfillment_Inbound_V0_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInboundV0.Path.Shipment {
    public struct Labels: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundV0Contracts.API
        package let shipmentId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.Path.Shipment {
    public var labels: Amazon.`Selling Partner`.FulfillmentInboundV0.Path.Shipment.Labels { .init(contract: contract, shipmentId: shipmentId) }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.Path.Shipment.Labels {
    public func get(
        pageType: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Request.GetQuery.PageType,
        labelType: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Request.GetQuery.LabelType,
        numberOfPackages: Int64? = nil,
        packageLabelsToPrint: Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<String>? = nil,
        numberOfPallets: Int64? = nil,
        pageSize: Int64? = nil,
        pageStartIndex: Int64? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInboundV0.Failure) -> Amazon.`Selling Partner`.FulfillmentInboundV0.GetLabelsResponse {
        try await self.contract.shipments.labels.get(
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Request.GetQuery(
                pageType: pageType,
                labelType: labelType,
                numberOfPackages: numberOfPackages,
                packageLabelsToPrint: packageLabelsToPrint,
                numberOfPallets: numberOfPallets,
                pageSize: pageSize,
                pageStartIndex: pageStartIndex
            )
        ).body
    }

    public func getReply(
        pageType: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Request.GetQuery.PageType,
        labelType: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Request.GetQuery.LabelType,
        numberOfPackages: Int64? = nil,
        packageLabelsToPrint: Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<String>? = nil,
        numberOfPallets: Int64? = nil,
        pageSize: Int64? = nil,
        pageStartIndex: Int64? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInboundV0.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Reply.GetHeaders, Amazon.`Selling Partner`.FulfillmentInboundV0.GetLabelsResponse>
    {
        try await self.contract.shipments.labels.get(
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Request.GetQuery(
                pageType: pageType,
                labelType: labelType,
                numberOfPackages: numberOfPackages,
                packageLabelsToPrint: packageLabelsToPrint,
                numberOfPallets: numberOfPallets,
                pageSize: pageSize,
                pageStartIndex: pageStartIndex
            )
        )
    }
}
