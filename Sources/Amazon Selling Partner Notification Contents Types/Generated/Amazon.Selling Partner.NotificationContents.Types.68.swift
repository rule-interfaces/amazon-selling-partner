import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentTrackingMilestoneChangedTrackingIdentifier: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var acsin: String?
        public var aftn: String?
        @Named("containerNumber")
        public var containerNumber: String?
        @Named("houseBillOfLadingNumber")
        public var houseBillOfLadingNumber: String?
        @Named("proNumber")
        public var proNumber: String?
        @Named("carrierTracking")
        public var carrierTracking: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedCarrierTracking?

        public init(
            id: String? = nil,
            acsin: String? = nil,
            aftn: String? = nil,
            containerNumber: String? = nil,
            houseBillOfLadingNumber: String? = nil,
            proNumber: String? = nil,
            carrierTracking: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedCarrierTracking? = nil
        ) {
            self.id = id
            self.acsin = acsin
            self.aftn = aftn
            self.containerNumber = containerNumber
            self.houseBillOfLadingNumber = houseBillOfLadingNumber
            self.proNumber = proNumber
            self.carrierTracking = carrierTracking
        }
    }
}
