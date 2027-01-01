import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingDetails: Hashable, Sendable, JSON.Coded {
        @Named("bookingId")
        public var bookingId: String
        @Named("carrierCode")
        public var carrierCode: Amazon.`Selling Partner`.WarehousingAndDistribution.CarrierCode?

        public init(bookingId: String, carrierCode: Amazon.`Selling Partner`.WarehousingAndDistribution.CarrierCode? = nil) {
            self.bookingId = bookingId
            self.carrierCode = carrierCode
        }
    }
}
