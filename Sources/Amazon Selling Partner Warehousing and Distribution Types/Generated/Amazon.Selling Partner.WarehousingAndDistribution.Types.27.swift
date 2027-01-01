import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CarrierCode: Hashable, Sendable, JSON.Coded {
        @Named("carrierCodeType")
        public var carrierCodeType: String?
        @Named("carrierCodeValue")
        public var carrierCodeValue: String?

        public init(carrierCodeType: String? = nil, carrierCodeValue: String? = nil) {
            self.carrierCodeType = carrierCodeType
            self.carrierCodeValue = carrierCodeValue
        }
    }
}
