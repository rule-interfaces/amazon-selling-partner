import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TermsAndConditionsNotAcceptedCarrier: Hashable, Sendable, JSON.Coded {
        @Named("CarrierName")
        public var carrierName: String

        public init(carrierName: String) {
            self.carrierName = carrierName
        }
    }
}
