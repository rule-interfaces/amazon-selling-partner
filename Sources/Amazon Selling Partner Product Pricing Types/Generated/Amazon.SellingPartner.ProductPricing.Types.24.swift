import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeaturedOffer: Hashable, Sendable, JSON.Coded {
        @Named("offerIdentifier")
        public var offerIdentifier: Amazon.SellingPartner.ProductPricing.OfferIdentifier
        public var condition: Amazon.SellingPartner.ProductPricing.FeaturedOffer.Condition?
        public var price: Amazon.SellingPartner.ProductPricing.Price?

        public init(
            offerIdentifier: Amazon.SellingPartner.ProductPricing.OfferIdentifier,
            condition: Amazon.SellingPartner.ProductPricing.FeaturedOffer.Condition? = nil,
            price: Amazon.SellingPartner.ProductPricing.Price? = nil
        ) {
            self.offerIdentifier = offerIdentifier
            self.condition = condition
            self.price = price
        }
    }
}

extension Amazon.SellingPartner.ProductPricing.FeaturedOffer.Condition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "New": .new
            case "Used": .used
            case "Collectible": .collectible
            case "Refurbished": .refurbished
            case "Club": .club
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "New"
        case .used: "Used"
        case .collectible: "Collectible"
        case .refurbished: "Refurbished"
        case .club: "Club"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.ProductPricing.FeaturedOffer {
    public enum Condition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case used
        case collectible
        case refurbished
        case club
        case other(String)
    }
}
