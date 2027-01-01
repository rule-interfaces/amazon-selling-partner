public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expiry: Hashable, Sendable, JSON.Coded {
        @Named("manufacturerDate")
        public var manufacturerDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("expiryDate")
        public var expiryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("expiryAfterDuration")
        public var expiryAfterDuration: Amazon.`Selling Partner`.VendorShipments.Duration?

        public init(
            manufacturerDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiryAfterDuration: Amazon.`Selling Partner`.VendorShipments.Duration? = nil
        ) {
            self.manufacturerDate = manufacturerDate
            self.expiryDate = expiryDate
            self.expiryAfterDuration = expiryAfterDuration
        }
    }
}
