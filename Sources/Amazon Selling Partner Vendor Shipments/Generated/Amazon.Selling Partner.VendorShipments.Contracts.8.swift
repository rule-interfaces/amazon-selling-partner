public import Amazon_Selling_Partner_Vendor_Shipments_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.VendorShipments.Path {
    public struct TransportLabels: Sendable {
        package let contract: AmazonSellingPartnerVendorShipmentsContracts.API
    }
}

extension Amazon.`Selling Partner`.VendorShipments.Path {
    public var transportLabels: Amazon.`Selling Partner`.VendorShipments.Path.TransportLabels { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.VendorShipments.Path.TransportLabels {
    public func list(
        limit: Int64? = nil,
        sortOrder: AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels.Request.ListQuery.SortOrder? = nil,
        nextToken: String? = nil,
        labelCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        labelCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        buyerReferenceNumber: String? = nil,
        vendorShipmentIdentifier: String? = nil,
        sellerWarehouseCode: String? = nil
    ) async throws(Amazon.`Selling Partner`.VendorShipments.Failure) -> Amazon.`Selling Partner`.VendorShipments.GetShipmentLabels {
        try await self.contract.transportLabels.list(
            AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels.Request.ListQuery(
                limit: limit,
                sortOrder: sortOrder,
                nextToken: nextToken,
                labelCreatedAfter: labelCreatedAfter,
                labelCreatedBefore: labelCreatedBefore,
                buyerReferenceNumber: buyerReferenceNumber,
                vendorShipmentIdentifier: vendorShipmentIdentifier,
                sellerWarehouseCode: sellerWarehouseCode
            )
        ).body
    }

    public func listReply(
        limit: Int64? = nil,
        sortOrder: AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels.Request.ListQuery.SortOrder? = nil,
        nextToken: String? = nil,
        labelCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        labelCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        buyerReferenceNumber: String? = nil,
        vendorShipmentIdentifier: String? = nil,
        sellerWarehouseCode: String? = nil
    ) async throws(Amazon.`Selling Partner`.VendorShipments.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels.Reply.ListHeaders, Amazon.`Selling Partner`.VendorShipments.GetShipmentLabels>
    {
        try await self.contract.transportLabels.list(
            AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels.Request.ListQuery(
                limit: limit,
                sortOrder: sortOrder,
                nextToken: nextToken,
                labelCreatedAfter: labelCreatedAfter,
                labelCreatedBefore: labelCreatedBefore,
                buyerReferenceNumber: buyerReferenceNumber,
                vendorShipmentIdentifier: vendorShipmentIdentifier,
                sellerWarehouseCode: sellerWarehouseCode
            )
        )
    }
}
