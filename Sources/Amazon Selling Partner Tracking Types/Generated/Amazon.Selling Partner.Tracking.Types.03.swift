import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Tracking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingIdentifier: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("carrierTracking")
        public var carrierTracking: Amazon.`Selling Partner`.Tracking.CarrierTracking?
        public var acsin: String?
        public var aftn: String?
        @Named("containerNumber")
        public var containerNumber: String?
        @Named("houseBillOfLadingNumber")
        public var houseBillOfLadingNumber: String?
        @Named("proNumber")
        public var proNumber: String?

        public init(
            id: String? = nil,
            carrierTracking: Amazon.`Selling Partner`.Tracking.CarrierTracking? = nil,
            acsin: String? = nil,
            aftn: String? = nil,
            containerNumber: String? = nil,
            houseBillOfLadingNumber: String? = nil,
            proNumber: String? = nil
        ) {
            self.id = id
            self.carrierTracking = carrierTracking
            self.acsin = acsin
            self.aftn = aftn
            self.containerNumber = containerNumber
            self.houseBillOfLadingNumber = houseBillOfLadingNumber
            self.proNumber = proNumber
        }
    }
}
