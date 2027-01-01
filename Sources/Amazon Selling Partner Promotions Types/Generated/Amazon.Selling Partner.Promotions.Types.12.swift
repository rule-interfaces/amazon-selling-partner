import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromotionBenefit: Hashable, Sendable, JSON.Coded {
        public var discount: Amazon.`Selling Partner`.Promotions.Discount?
        @Named("benefitQuantity")
        public var benefitQuantity: Int64?
        @Named("perCustomerUses")
        public var perCustomerUses: Int64?
        public var stacking: Amazon.`Selling Partner`.Promotions.PromotionBenefit.Stacking?
        @Named("additionalTiers")
        public var additionalTiers: [Amazon.`Selling Partner`.Promotions.BenefitTier]?

        public init(
            discount: Amazon.`Selling Partner`.Promotions.Discount? = nil,
            benefitQuantity: Int64? = nil,
            perCustomerUses: Int64? = nil,
            stacking: Amazon.`Selling Partner`.Promotions.PromotionBenefit.Stacking? = nil,
            additionalTiers: [Amazon.`Selling Partner`.Promotions.BenefitTier]? = nil
        ) {
            self.discount = discount
            self.benefitQuantity = benefitQuantity
            self.perCustomerUses = perCustomerUses
            self.stacking = stacking
            self.additionalTiers = additionalTiers
        }
    }
}

extension Amazon.`Selling Partner`.Promotions.PromotionBenefit.Stacking {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOWED": .allowed
            case "NOT_ALLOWED": .notAllowed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowed: "ALLOWED"
        case .notAllowed: "NOT_ALLOWED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Promotions.PromotionBenefit {
    public enum Stacking: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowed
        case notAllowed
        case other(String)
    }
}
