import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingIdentifier: Hashable, Sendable, JSON.Coded {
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
        public var carrierTracking: Amazon.`Selling Partner`.Notifications.TrackingIdentifier.CarrierTracking?

        public init(
            id: String? = nil,
            acsin: String? = nil,
            aftn: String? = nil,
            containerNumber: String? = nil,
            houseBillOfLadingNumber: String? = nil,
            proNumber: String? = nil,
            carrierTracking: Amazon.`Selling Partner`.Notifications.TrackingIdentifier.CarrierTracking? = nil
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

extension Amazon.`Selling Partner`.Notifications.TrackingIdentifier {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CarrierTracking: Hashable, Sendable, JSON.Coded {
        @Named("trackingNumber")
        public var trackingNumber: String
        @Named("carrierCode")
        public var carrierCode: String?

        public init(trackingNumber: String, carrierCode: String? = nil) {
            self.trackingNumber = trackingNumber
            self.carrierCode = carrierCode
        }
    }
}
