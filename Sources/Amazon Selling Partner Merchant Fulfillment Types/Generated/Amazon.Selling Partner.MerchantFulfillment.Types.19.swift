public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalSellerInput: Hashable, Sendable, JSON.Coded {
        @Named("DataType")
        public var dataType: String?
        @Named("ValueAsString")
        public var valueAsString: String?
        @Named("ValueAsBoolean")
        public var valueAsBoolean: Bool?
        @Named("ValueAsInteger")
        public var valueAsInteger: Int64?
        @Named("ValueAsTimestamp")
        public var valueAsTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("ValueAsAddress")
        public var valueAsAddress: Amazon.`Selling Partner`.MerchantFulfillment.Address?
        @Named("ValueAsWeight")
        public var valueAsWeight: Amazon.`Selling Partner`.MerchantFulfillment.Weight?
        @Named("ValueAsDimension")
        public var valueAsDimension: Amazon.`Selling Partner`.MerchantFulfillment.Length?
        @Named("ValueAsCurrency")
        public var valueAsCurrency: Amazon.`Selling Partner`.MerchantFulfillment.CurrencyAmount?

        public init(
            dataType: String? = nil,
            valueAsString: String? = nil,
            valueAsBoolean: Bool? = nil,
            valueAsInteger: Int64? = nil,
            valueAsTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            valueAsAddress: Amazon.`Selling Partner`.MerchantFulfillment.Address? = nil,
            valueAsWeight: Amazon.`Selling Partner`.MerchantFulfillment.Weight? = nil,
            valueAsDimension: Amazon.`Selling Partner`.MerchantFulfillment.Length? = nil,
            valueAsCurrency: Amazon.`Selling Partner`.MerchantFulfillment.CurrencyAmount? = nil
        ) {
            self.dataType = dataType
            self.valueAsString = valueAsString
            self.valueAsBoolean = valueAsBoolean
            self.valueAsInteger = valueAsInteger
            self.valueAsTimestamp = valueAsTimestamp
            self.valueAsAddress = valueAsAddress
            self.valueAsWeight = valueAsWeight
            self.valueAsDimension = valueAsDimension
            self.valueAsCurrency = valueAsCurrency
        }
    }
}
