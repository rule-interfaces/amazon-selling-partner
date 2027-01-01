import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentDetails: Hashable, Sendable, JSON.Coded {
        @Named("isPriorityShipment")
        public var isPriorityShipment: Bool
        @Named("isPslipRequired")
        public var isPslipRequired: Bool
        @Named("shipMethod")
        public var shipMethod: String
        @Named("shipmentDates")
        public var shipmentDates: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.ShipmentDates
        @Named("messageToCustomer")
        public var messageToCustomer: String
        @Named("isScheduledDeliveryShipment")
        public var isScheduledDeliveryShipment: Bool?
        @Named("isGift")
        public var isGift: Bool?

        public init(
            isPriorityShipment: Bool,
            isPslipRequired: Bool,
            shipMethod: String,
            shipmentDates: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.ShipmentDates,
            messageToCustomer: String,
            isScheduledDeliveryShipment: Bool? = nil,
            isGift: Bool? = nil
        ) {
            self.isPriorityShipment = isPriorityShipment
            self.isPslipRequired = isPslipRequired
            self.shipMethod = shipMethod
            self.shipmentDates = shipmentDates
            self.messageToCustomer = messageToCustomer
            self.isScheduledDeliveryShipment = isScheduledDeliveryShipment
            self.isGift = isGift
        }
    }
}
