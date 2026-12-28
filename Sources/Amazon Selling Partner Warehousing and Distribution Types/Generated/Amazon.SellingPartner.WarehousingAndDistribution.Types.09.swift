import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingDetails: Hashable, Sendable, JSON.Coded {
        @Named("bookingId")
        public var bookingId: String
        @Named("carrierCode")
        public var carrierCode: Amazon.SellingPartner.WarehousingAndDistribution.CarrierCode?

        public init(bookingId: String, carrierCode: Amazon.SellingPartner.WarehousingAndDistribution.CarrierCode? = nil) {
            self.bookingId = bookingId
            self.carrierCode = carrierCode
        }
    }
}
