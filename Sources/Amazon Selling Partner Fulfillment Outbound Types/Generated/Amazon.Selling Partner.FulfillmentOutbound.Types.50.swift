public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipment: Hashable, Sendable, JSON.Coded {
        @Named("amazonShipmentId")
        public var amazonShipmentId: String
        @Named("amazonFacility")
        public var amazonFacility: Amazon.`Selling Partner`.FulfillmentOutbound.AmazonFacility
        public var status: String
        public var items: [Amazon.`Selling Partner`.FulfillmentOutbound.ShipmentItem]
        @Named("shipTime")
        public var shipTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deliveryTime")
        public var deliveryTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("shippingNotes")
        public var shippingNotes: [String]?
        public var packages: [Amazon.`Selling Partner`.FulfillmentOutbound.Package]?
        @Named("serviceLevel")
        public var serviceLevel: Amazon.`Selling Partner`.FulfillmentOutbound.ShipmentServiceLevel?

        public init(
            amazonShipmentId: String,
            amazonFacility: Amazon.`Selling Partner`.FulfillmentOutbound.AmazonFacility,
            status: String,
            items: [Amazon.`Selling Partner`.FulfillmentOutbound.ShipmentItem],
            shipTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deliveryTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shippingNotes: [String]? = nil,
            packages: [Amazon.`Selling Partner`.FulfillmentOutbound.Package]? = nil,
            serviceLevel: Amazon.`Selling Partner`.FulfillmentOutbound.ShipmentServiceLevel? = nil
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
