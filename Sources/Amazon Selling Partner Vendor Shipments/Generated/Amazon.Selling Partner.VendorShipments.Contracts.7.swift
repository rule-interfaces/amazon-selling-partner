public import Amazon_Selling_Partner_Vendor_Shipments_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.VendorShipments.Path {
    public struct Shipments: Sendable {
        package let contract: AmazonSellingPartnerVendorShipmentsContracts.API
    }
}

extension Amazon.`Selling Partner`.VendorShipments.Path {
    public var shipments: Amazon.`Selling Partner`.VendorShipments.Path.Shipments { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.VendorShipments.Path.Shipments {
    public func list(
        limit: Int64? = nil,
        sortOrder: AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Request.ListQuery.SortOrder? = nil,
        nextToken: String? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        shipmentConfirmedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        shipmentConfirmedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        packageLabelCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        packageLabelCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        shippedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        shippedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        estimatedDeliveryBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        estimatedDeliveryAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        shipmentDeliveryBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        shipmentDeliveryAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        requestedPickUpBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        requestedPickUpAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        scheduledPickUpBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        scheduledPickUpAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        currentShipmentStatus: String? = nil,
        vendorShipmentIdentifier: String? = nil,
        buyerReferenceNumber: String? = nil,
        buyerWarehouseCode: String? = nil,
        sellerWarehouseCode: String? = nil
    ) async throws(Amazon.`Selling Partner`.VendorShipments.Failure) -> Amazon.`Selling Partner`.VendorShipments.GetShipmentDetailsResponse {
        try await self.contract.shipments.list(
            AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Request.ListQuery(
                limit: limit,
                sortOrder: sortOrder,
                nextToken: nextToken,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                shipmentConfirmedBefore: shipmentConfirmedBefore,
                shipmentConfirmedAfter: shipmentConfirmedAfter,
                packageLabelCreatedBefore: packageLabelCreatedBefore,
                packageLabelCreatedAfter: packageLabelCreatedAfter,
                shippedBefore: shippedBefore,
                shippedAfter: shippedAfter,
                estimatedDeliveryBefore: estimatedDeliveryBefore,
                estimatedDeliveryAfter: estimatedDeliveryAfter,
                shipmentDeliveryBefore: shipmentDeliveryBefore,
                shipmentDeliveryAfter: shipmentDeliveryAfter,
                requestedPickUpBefore: requestedPickUpBefore,
                requestedPickUpAfter: requestedPickUpAfter,
                scheduledPickUpBefore: scheduledPickUpBefore,
                scheduledPickUpAfter: scheduledPickUpAfter,
                currentShipmentStatus: currentShipmentStatus,
                vendorShipmentIdentifier: vendorShipmentIdentifier,
                buyerReferenceNumber: buyerReferenceNumber,
                buyerWarehouseCode: buyerWarehouseCode,
                sellerWarehouseCode: sellerWarehouseCode
            )
        ).body
    }

    public func submit(
        shipments: [Amazon.`Selling Partner`.VendorShipments.Shipment]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorShipments.Failure) -> Amazon.`Selling Partner`.VendorShipments.SubmitShipmentConfirmationsResponse {
        try await self.contract.shipments.submit(AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Request.Submit(shipments: shipments)).body
    }

    public func listReply(
        limit: Int64? = nil,
        sortOrder: AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Request.ListQuery.SortOrder? = nil,
        nextToken: String? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        shipmentConfirmedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        shipmentConfirmedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        packageLabelCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        packageLabelCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        shippedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        shippedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        estimatedDeliveryBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        estimatedDeliveryAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        shipmentDeliveryBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        shipmentDeliveryAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        requestedPickUpBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        requestedPickUpAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        scheduledPickUpBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        scheduledPickUpAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        currentShipmentStatus: String? = nil,
        vendorShipmentIdentifier: String? = nil,
        buyerReferenceNumber: String? = nil,
        buyerWarehouseCode: String? = nil,
        sellerWarehouseCode: String? = nil
    ) async throws(Amazon.`Selling Partner`.VendorShipments.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Reply.ListHeaders, Amazon.`Selling Partner`.VendorShipments.GetShipmentDetailsResponse>
    {
        try await self.contract.shipments.list(
            AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Request.ListQuery(
                limit: limit,
                sortOrder: sortOrder,
                nextToken: nextToken,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                shipmentConfirmedBefore: shipmentConfirmedBefore,
                shipmentConfirmedAfter: shipmentConfirmedAfter,
                packageLabelCreatedBefore: packageLabelCreatedBefore,
                packageLabelCreatedAfter: packageLabelCreatedAfter,
                shippedBefore: shippedBefore,
                shippedAfter: shippedAfter,
                estimatedDeliveryBefore: estimatedDeliveryBefore,
                estimatedDeliveryAfter: estimatedDeliveryAfter,
                shipmentDeliveryBefore: shipmentDeliveryBefore,
                shipmentDeliveryAfter: shipmentDeliveryAfter,
                requestedPickUpBefore: requestedPickUpBefore,
                requestedPickUpAfter: requestedPickUpAfter,
                scheduledPickUpBefore: scheduledPickUpBefore,
                scheduledPickUpAfter: scheduledPickUpAfter,
                currentShipmentStatus: currentShipmentStatus,
                vendorShipmentIdentifier: vendorShipmentIdentifier,
                buyerReferenceNumber: buyerReferenceNumber,
                buyerWarehouseCode: buyerWarehouseCode,
                sellerWarehouseCode: sellerWarehouseCode
            )
        )
    }

    public func submitReply(
        shipments: [Amazon.`Selling Partner`.VendorShipments.Shipment]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorShipments.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Reply.SubmitHeaders, Amazon.`Selling Partner`.VendorShipments.SubmitShipmentConfirmationsResponse>
    {
        try await self.contract.shipments.submit(AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Request.Submit(shipments: shipments))
    }
}
