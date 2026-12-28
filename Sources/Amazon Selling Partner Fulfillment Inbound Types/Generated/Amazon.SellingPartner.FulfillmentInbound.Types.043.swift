public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboundPlan: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("inboundPlanId")
        public var inboundPlanId: String
        @Named("lastUpdatedAt")
        public var lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("marketplaceIds")
        public var marketplaceIds: [String]
        public var name: String
        @Named("sourceAddress")
        public var sourceAddress: Amazon.SellingPartner.FulfillmentInbound.Address
        public var status: String
        @Named("packingOptions")
        public var packingOptions: [Amazon.SellingPartner.FulfillmentInbound.PackingOptionSummary]?
        @Named("placementOptions")
        public var placementOptions: [Amazon.SellingPartner.FulfillmentInbound.PlacementOptionSummary]?
        public var shipments: [Amazon.SellingPartner.FulfillmentInbound.ShipmentSummary]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            inboundPlanId: String,
            lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaceIds: [String],
            name: String,
            sourceAddress: Amazon.SellingPartner.FulfillmentInbound.Address,
            status: String,
            packingOptions: [Amazon.SellingPartner.FulfillmentInbound.PackingOptionSummary]? = nil,
            placementOptions: [Amazon.SellingPartner.FulfillmentInbound.PlacementOptionSummary]? = nil,
            shipments: [Amazon.SellingPartner.FulfillmentInbound.ShipmentSummary]? = nil
        ) {
            self.createdAt = createdAt
            self.inboundPlanId = inboundPlanId
            self.lastUpdatedAt = lastUpdatedAt
            self.marketplaceIds = marketplaceIds
            self.name = name
            self.sourceAddress = sourceAddress
            self.status = status
            self.packingOptions = packingOptions
            self.placementOptions = placementOptions
            self.shipments = shipments
        }
    }
}
