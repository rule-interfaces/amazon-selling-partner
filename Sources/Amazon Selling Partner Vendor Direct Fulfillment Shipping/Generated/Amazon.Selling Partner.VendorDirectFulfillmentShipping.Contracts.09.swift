public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path {
    public struct ShippingLabels: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path {
    public var shippingLabels: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path.ShippingLabels { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path.ShippingLabels {
    public func list(
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        shipFromPartyId: String? = nil,
        limit: Int64? = nil,
        sortOrder: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShippingLabels.Request.ListQuery.SortOrder? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Failure) -> Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShippingLabelList {
        try await self.contract.shippingLabels.list(
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShippingLabels.Request.ListQuery(
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                shipFromPartyId: shipFromPartyId,
                limit: limit,
                sortOrder: sortOrder,
                nextToken: nextToken
            )
        ).body
    }

    public func submit(
        shippingLabelRequests: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShippingLabelRequest]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Failure) -> Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.TransactionReference {
        try await self.contract.shippingLabels.submit(AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShippingLabels.Request.Submit(shippingLabelRequests: shippingLabelRequests)).body
    }

    public func listReply(
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        shipFromPartyId: String? = nil,
        limit: Int64? = nil,
        sortOrder: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShippingLabels.Request.ListQuery.SortOrder? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShippingLabels.Reply.ListHeaders,
            Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShippingLabelList
        >
    {
        try await self.contract.shippingLabels.list(
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShippingLabels.Request.ListQuery(
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                shipFromPartyId: shipFromPartyId,
                limit: limit,
                sortOrder: sortOrder,
                nextToken: nextToken
            )
        )
    }

    public func submitReply(
        shippingLabelRequests: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShippingLabelRequest]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShippingLabels.Reply.SubmitHeaders,
            Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.TransactionReference
        >
    {
        try await self.contract.shippingLabels.submit(AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShippingLabels.Request.Submit(shippingLabelRequests: shippingLabelRequests))
    }
}
