public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.MerchantFulfillment {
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
        public var valueAsAddress: Amazon.SellingPartner.MerchantFulfillment.Address?
        @Named("ValueAsWeight")
        public var valueAsWeight: Amazon.SellingPartner.MerchantFulfillment.Weight?
        @Named("ValueAsDimension")
        public var valueAsDimension: Amazon.SellingPartner.MerchantFulfillment.Length?
        @Named("ValueAsCurrency")
        public var valueAsCurrency: Amazon.SellingPartner.MerchantFulfillment.CurrencyAmount?

        public init(
            dataType: String? = nil,
            valueAsString: String? = nil,
            valueAsBoolean: Bool? = nil,
            valueAsInteger: Int64? = nil,
            valueAsTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            valueAsAddress: Amazon.SellingPartner.MerchantFulfillment.Address? = nil,
            valueAsWeight: Amazon.SellingPartner.MerchantFulfillment.Weight? = nil,
            valueAsDimension: Amazon.SellingPartner.MerchantFulfillment.Length? = nil,
            valueAsCurrency: Amazon.SellingPartner.MerchantFulfillment.CurrencyAmount? = nil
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
