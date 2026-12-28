public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipment: Hashable, Sendable, JSON.Coded {
        @Named("amazonShipmentId")
        public var amazonShipmentId: String
        @Named("amazonFacility")
        public var amazonFacility: Amazon.SellingPartner.FulfillmentOutbound.AmazonFacility
        public var status: String
        public var items: [Amazon.SellingPartner.FulfillmentOutbound.ShipmentItem]
        @Named("shipTime")
        public var shipTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deliveryTime")
        public var deliveryTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("shippingNotes")
        public var shippingNotes: [String]?
        public var packages: [Amazon.SellingPartner.FulfillmentOutbound.Package]?
        @Named("serviceLevel")
        public var serviceLevel: Amazon.SellingPartner.FulfillmentOutbound.ShipmentServiceLevel?

        public init(
            amazonShipmentId: String,
            amazonFacility: Amazon.SellingPartner.FulfillmentOutbound.AmazonFacility,
            status: String,
            items: [Amazon.SellingPartner.FulfillmentOutbound.ShipmentItem],
            shipTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deliveryTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shippingNotes: [String]? = nil,
            packages: [Amazon.SellingPartner.FulfillmentOutbound.Package]? = nil,
            serviceLevel: Amazon.SellingPartner.FulfillmentOutbound.ShipmentServiceLevel? = nil
        ) {
            self.amazonShipmentId = amazonShipmentId
            self.amazonFacility = amazonFacility
            self.status = status
            self.items = items
            self.shipTime = shipTime
            self.deliveryTime = deliveryTime
            self.shippingNotes = shippingNotes
            self.packages = packages
            self.serviceLevel = serviceLevel
        }
    }
}
