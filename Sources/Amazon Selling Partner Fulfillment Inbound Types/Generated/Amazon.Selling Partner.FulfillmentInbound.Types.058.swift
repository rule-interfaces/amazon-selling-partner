public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackingOption: Hashable, Sendable, JSON.Coded {
        public var discounts: [Amazon.`Selling Partner`.FulfillmentInbound.Incentive]
        public var fees: [Amazon.`Selling Partner`.FulfillmentInbound.Incentive]
        @Named("packingGroups")
        public var packingGroups: [String]
        @Named("packingOptionId")
        public var packingOptionId: String
        public var status: String
        @Named("supportedConfigurations")
        public var supportedConfigurations: [Amazon.`Selling Partner`.FulfillmentInbound.PackingConfiguration]
        @Named("supportedShippingConfigurations")
        public var supportedShippingConfigurations: [Amazon.`Selling Partner`.FulfillmentInbound.ShippingConfiguration]
        public var expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            discounts: [Amazon.`Selling Partner`.FulfillmentInbound.Incentive],
            fees: [Amazon.`Selling Partner`.FulfillmentInbound.Incentive],
            packingGroups: [String],
            packingOptionId: String,
            status: String,
            supportedConfigurations: [Amazon.`Selling Partner`.FulfillmentInbound.PackingConfiguration],
            supportedShippingConfigurations: [Amazon.`Selling Partner`.FulfillmentInbound.ShippingConfiguration],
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
