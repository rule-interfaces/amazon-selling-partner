import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LowestPricedOffersInput: Hashable, Sendable, JSON.Coded {
        @Named("itemCondition")
        public var itemCondition: Amazon.SellingPartner.ProductPricing.LowestPricedOffersInput.ItemCondition
        @Named("offerType")
        public let offerType: Amazon.SellingPartner.ProductPricing.LowestPricedOffersInput.OfferType

        public init(itemCondition: Amazon.SellingPartner.ProductPricing.LowestPricedOffersInput.ItemCondition) {
            self.itemCondition = itemCondition
            self.offerType = .consumer
        }

        private init(itemCondition: Amazon.SellingPartner.ProductPricing.LowestPricedOffersInput.ItemCondition, offerType: Amazon.SellingPartner.ProductPricing.LowestPricedOffersInput.OfferType) {
            self.itemCondition = itemCondition
            self.offerType = offerType
        }
    }
}

extension Amazon.SellingPartner.ProductPricing.LowestPricedOffersInput.ItemCondition {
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

extension Amazon.SellingPartner.ProductPricing.LowestPricedOffersInput.OfferType {
    public var description: String { rawValue }
}

extension Amazon.SellingPartner.ProductPricing.LowestPricedOffersInput {
    public enum ItemCondition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case used
        case collectible
        case refurbished
        case club
        case other(String)
    }
}

extension Amazon.SellingPartner.ProductPricing.LowestPricedOffersInput {
    public enum OfferType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case consumer = "Consumer"
    }
}
