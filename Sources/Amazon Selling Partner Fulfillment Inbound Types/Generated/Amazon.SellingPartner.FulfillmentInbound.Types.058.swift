public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackingOption: Hashable, Sendable, JSON.Coded {
        public var discounts: [Amazon.SellingPartner.FulfillmentInbound.Incentive]
        public var fees: [Amazon.SellingPartner.FulfillmentInbound.Incentive]
        @Named("packingGroups")
        public var packingGroups: [String]
        @Named("packingOptionId")
        public var packingOptionId: String
        public var status: String
        @Named("supportedConfigurations")
        public var supportedConfigurations: [Amazon.SellingPartner.FulfillmentInbound.PackingConfiguration]
        @Named("supportedShippingConfigurations")
        public var supportedShippingConfigurations: [Amazon.SellingPartner.FulfillmentInbound.ShippingConfiguration]
        public var expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            discounts: [Amazon.SellingPartner.FulfillmentInbound.Incentive],
            fees: [Amazon.SellingPartner.FulfillmentInbound.Incentive],
            packingGroups: [String],
            packingOptionId: String,
            status: String,
            supportedConfigurations: [Amazon.SellingPartner.FulfillmentInbound.PackingConfiguration],
            supportedShippingConfigurations: [Amazon.SellingPartner.FulfillmentInbound.ShippingConfiguration],
            expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.discounts = discounts
            self.fees = fees
            self.packingGroups = packingGroups
            self.packingOptionId = packingOptionId
            self.status = status
            self.supportedConfigurations = supportedConfigurations
            self.supportedShippingConfigurations = supportedShippingConfigurations
            self.expiration = expiration
        }
    }
}
