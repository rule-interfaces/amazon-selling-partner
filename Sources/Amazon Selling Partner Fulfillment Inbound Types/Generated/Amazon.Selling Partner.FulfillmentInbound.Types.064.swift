import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransportationOption: Hashable, Sendable, JSON.Coded {
        public var carrier: Amazon.`Selling Partner`.FulfillmentInbound.Carrier
        public var preconditions: [String]
        @Named("shipmentId")
        public var shipmentId: String
        @Named("shippingMode")
        public var shippingMode: String
        @Named("shippingSolution")
        public var shippingSolution: String
        @Named("transportationOptionId")
        public var transportationOptionId: String
        @Named("carrierAppointment")
        public var carrierAppointment: Amazon.`Selling Partner`.FulfillmentInbound.CarrierAppointment?
        public var quote: Amazon.`Selling Partner`.FulfillmentInbound.Quote?

        public init(
            carrier: Amazon.`Selling Partner`.FulfillmentInbound.Carrier,
            preconditions: [String],
            shipmentId: String,
            shippingMode: String,
            shippingSolution: String,
            transportationOptionId: String,
            carrierAppointment: Amazon.`Selling Partner`.FulfillmentInbound.CarrierAppointment? = nil,
            quote: Amazon.`Selling Partner`.FulfillmentInbound.Quote? = nil
        ) {
            self.carrier = carrier
            self.preconditions = preconditions
            self.shipmentId = shipmentId
            self.shippingMode = shippingMode
            self.shippingSolution = shippingSolution
            self.transportationOptionId = transportationOptionId
            self.carrierAppointment = carrierAppointment
            self.quote = quote
        }
    }
}
