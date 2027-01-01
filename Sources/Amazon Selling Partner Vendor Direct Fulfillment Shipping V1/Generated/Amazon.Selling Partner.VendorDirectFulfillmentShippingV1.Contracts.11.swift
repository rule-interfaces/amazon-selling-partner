public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_V1_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Path {
    public struct CustomerInvoices: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Path {
    public var customerInvoices: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Path.CustomerInvoices { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Path.CustomerInvoices {
    public func list(
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        shipFromPartyId: String? = nil,
        limit: Int64? = nil,
        sortOrder: AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Request.ListQuery.SortOrder? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure) -> Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.GetCustomerInvoicesResponse {
        try await self.contract.customerInvoices.list(
            AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Request.ListQuery(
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
        sortOrder: AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Request.ListQuery.SortOrder? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Reply.ListHeaders,
            Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.GetCustomerInvoicesResponse
        >
    {
        try await self.contract.customerInvoices.list(
            AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Request.ListQuery(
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
