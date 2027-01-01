import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentedFeaturedOffer: Hashable, Sendable, JSON.Coded {
        @Named("sellerId")
        public var sellerId: String
        @Named("fulfillmentType")
        public var fulfillmentType: Amazon.`Selling Partner`.ProductPricing.SegmentedFeaturedOffer.FulfillmentType
        @Named("listingPrice")
        public var listingPrice: Amazon.`Selling Partner`.ProductPricing.MoneyType
        @Named("featuredOfferSegments")
        public var featuredOfferSegments: [Amazon.`Selling Partner`.ProductPricing.FeaturedOfferSegment]
        public var condition: Amazon.`Selling Partner`.ProductPricing.SegmentedFeaturedOffer.Condition?
        @Named("subCondition")
        public var subCondition: Amazon.`Selling Partner`.ProductPricing.SegmentedFeaturedOffer.SubCondition?
        @Named("shippingOptions")
        public var shippingOptions: [Amazon.`Selling Partner`.ProductPricing.ShippingOption]?
        public var points: Amazon.`Selling Partner`.ProductPricing.Points?
        @Named("primeDetails")
        public var primeDetails: Amazon.`Selling Partner`.ProductPricing.PrimeDetails?
        public var promotions: [Amazon.`Selling Partner`.ProductPricing.Promotion]?

        public init(
            sellerId: String,
            fulfillmentType: Amazon.`Selling Partner`.ProductPricing.SegmentedFeaturedOffer.FulfillmentType,
            listingPrice: Amazon.`Selling Partner`.ProductPricing.MoneyType,
            featuredOfferSegments: [Amazon.`Selling Partner`.ProductPricing.FeaturedOfferSegment],
            condition: Amazon.`Selling Partner`.ProductPricing.SegmentedFeaturedOffer.Condition? = nil,
            subCondition: Amazon.`Selling Partner`.ProductPricing.SegmentedFeaturedOffer.SubCondition? = nil,
            shippingOptions: [Amazon.`Selling Partner`.ProductPricing.ShippingOption]? = nil,
            points: Amazon.`Selling Partner`.ProductPricing.Points? = nil,
            primeDetails: Amazon.`Selling Partner`.ProductPricing.PrimeDetails? = nil,
            promotions: [Amazon.`Selling Partner`.ProductPricing.Promotion]? = nil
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

extension Amazon.`Selling Partner`.ProductPricing.SegmentedFeaturedOffer.Condition {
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

extension Amazon.`Selling Partner`.ProductPricing.SegmentedFeaturedOffer.SubCondition {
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

extension Amazon.`Selling Partner`.ProductPricing.SegmentedFeaturedOffer.FulfillmentType {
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

extension Amazon.`Selling Partner`.ProductPricing.SegmentedFeaturedOffer {
    public enum Condition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case used
        case collectible
        case refurbished
        case club
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ProductPricing.SegmentedFeaturedOffer {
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

extension Amazon.`Selling Partner`.ProductPricing.SegmentedFeaturedOffer {
    public enum FulfillmentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case afn
        case mfn
        case other(String)
    }
}
