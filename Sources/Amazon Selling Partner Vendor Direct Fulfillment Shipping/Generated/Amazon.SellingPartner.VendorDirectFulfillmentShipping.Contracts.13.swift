public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path {
    public struct PackingSlips: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path {
    public var packingSlips: Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path.PackingSlips { .init(contract: contract) }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path.PackingSlips {
    public func list(
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        shipFromPartyId: String? = nil,
        limit: Int64? = nil,
        sortOrder: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.PackingSlips.Request.ListQuery.SortOrder? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SellingPartner.VendorDirectFulfillmentShipping.Failure) -> Amazon.SellingPartner.VendorDirectFulfillmentShipping.PackingSlipList {
        try await self.contract.packingSlips.list(
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.PackingSlips.Request.ListQuery(
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                shipFromPartyId: shipFromPartyId,
                limit: limit,
                sortOrder: sortOrder,
                nextToken: nextToken
            )
        ).body
    }

    public func listReply(
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        shipFromPartyId: String? = nil,
        limit: Int64? = nil,
        sortOrder: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.PackingSlips.Request.ListQuery.SortOrder? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SellingPartner.VendorDirectFulfillmentShipping.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.PackingSlips.Reply.ListHeaders, Amazon.SellingPartner.VendorDirectFulfillmentShipping.PackingSlipList>
    {
        try await self.contract.packingSlips.list(
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.PackingSlips.Request.ListQuery(
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                shipFromPartyId: shipFromPartyId,
                limit: limit,
                sortOrder: sortOrder,
                nextToken: nextToken
            )
        )
    }
}
