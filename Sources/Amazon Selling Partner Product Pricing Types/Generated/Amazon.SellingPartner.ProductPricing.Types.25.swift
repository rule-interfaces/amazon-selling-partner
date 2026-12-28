import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentedFeaturedOffer: Hashable, Sendable, JSON.Coded {
        @Named("sellerId")
        public var sellerId: String
        @Named("fulfillmentType")
        public var fulfillmentType: Amazon.SellingPartner.ProductPricing.SegmentedFeaturedOffer.FulfillmentType
        @Named("listingPrice")
        public var listingPrice: Amazon.SellingPartner.ProductPricing.MoneyType
        @Named("featuredOfferSegments")
        public var featuredOfferSegments: [Amazon.SellingPartner.ProductPricing.FeaturedOfferSegment]
        public var condition: Amazon.SellingPartner.ProductPricing.SegmentedFeaturedOffer.Condition?
        @Named("subCondition")
        public var subCondition: Amazon.SellingPartner.ProductPricing.SegmentedFeaturedOffer.SubCondition?
        @Named("shippingOptions")
        public var shippingOptions: [Amazon.SellingPartner.ProductPricing.ShippingOption]?
        public var points: Amazon.SellingPartner.ProductPricing.Points?
        @Named("primeDetails")
        public var primeDetails: Amazon.SellingPartner.ProductPricing.PrimeDetails?
        public var promotions: [Amazon.SellingPartner.ProductPricing.Promotion]?

        public init(
            sellerId: String,
            fulfillmentType: Amazon.SellingPartner.ProductPricing.SegmentedFeaturedOffer.FulfillmentType,
            listingPrice: Amazon.SellingPartner.ProductPricing.MoneyType,
            featuredOfferSegments: [Amazon.SellingPartner.ProductPricing.FeaturedOfferSegment],
            condition: Amazon.SellingPartner.ProductPricing.SegmentedFeaturedOffer.Condition? = nil,
            subCondition: Amazon.SellingPartner.ProductPricing.SegmentedFeaturedOffer.SubCondition? = nil,
            shippingOptions: [Amazon.SellingPartner.ProductPricing.ShippingOption]? = nil,
            points: Amazon.SellingPartner.ProductPricing.Points? = nil,
            primeDetails: Amazon.SellingPartner.ProductPricing.PrimeDetails? = nil,
            promotions: [Amazon.SellingPartner.ProductPricing.Promotion]? = nil
        ) {
            self.sellerId = sellerId
            self.fulfillmentType = fulfillmentType
            self.listingPrice = listingPrice
            self.featuredOfferSegments = featuredOfferSegments
            self.condition = condition
            self.subCondition = subCondition
            self.shippingOptions = shippingOptions
            self.points = points
            self.primeDetails = primeDetails
            self.promotions = promotions
        }
    }
}

extension Amazon.SellingPartner.ProductPricing.SegmentedFeaturedOffer.Condition {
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

extension Amazon.SellingPartner.ProductPricing.SegmentedFeaturedOffer.SubCondition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "New": .new
            case "Mint": .mint
            case "VeryGood": .veryGood
            case "Good": .good
            case "Acceptable": .acceptable
            case "Poor": .poor
            case "Club": .club
            case "OEM": .oem
            case "Warranty": .warranty
            case "RefurbishedWarranty": .refurbishedWarranty
            case "Refurbished": .refurbished
            case "OpenBox": .openBox
            case "Other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "New"
        case .mint: "Mint"
        case .veryGood: "VeryGood"
        case .good: "Good"
        case .acceptable: "Acceptable"
        case .poor: "Poor"
        case .club: "Club"
        case .oem: "OEM"
        case .warranty: "Warranty"
        case .refurbishedWarranty: "RefurbishedWarranty"
        case .refurbished: "Refurbished"
        case .openBox: "OpenBox"
        case .other: "Other"
        case .otherValue(let value): value
        }
    }
}

extension Amazon.SellingPartner.ProductPricing.SegmentedFeaturedOffer.FulfillmentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AFN": .afn
            case "MFN": .mfn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .afn: "AFN"
        case .mfn: "MFN"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.ProductPricing.SegmentedFeaturedOffer {
    public enum Condition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case used
        case collectible
        case refurbished
        case club
        case other(String)
    }
}

extension Amazon.SellingPartner.ProductPricing.SegmentedFeaturedOffer {
    public enum SubCondition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case mint
        case veryGood
        case good
        case acceptable
        case poor
        case club
        case oem
        case warranty
        case refurbishedWarranty
        case refurbished
        case openBox
        case other
        case otherValue(String)
    }
}

extension Amazon.SellingPartner.ProductPricing.SegmentedFeaturedOffer {
    public enum FulfillmentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case afn
        case mfn
        case other(String)
    }
}
