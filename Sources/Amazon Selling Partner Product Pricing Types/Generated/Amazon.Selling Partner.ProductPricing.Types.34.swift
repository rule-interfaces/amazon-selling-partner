import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeaturedOfferSegment: Hashable, Sendable, JSON.Coded {
        @Named("customerMembership")
        public var customerMembership: Amazon.`Selling Partner`.ProductPricing.FeaturedOfferSegment.CustomerMembership
        @Named("segmentDetails")
        public var segmentDetails: Amazon.`Selling Partner`.ProductPricing.SegmentDetails

        public init(customerMembership: Amazon.`Selling Partner`.ProductPricing.FeaturedOfferSegment.CustomerMembership, segmentDetails: Amazon.`Selling Partner`.ProductPricing.SegmentDetails) {
            self.customerMembership = customerMembership
            self.segmentDetails = segmentDetails
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricing.FeaturedOfferSegment.CustomerMembership {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PRIME": .prime
            case "NON_PRIME": .nonPrime
            case "DEFAULT": .`default`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prime: "PRIME"
        case .nonPrime: "NON_PRIME"
        case .`default`: "DEFAULT"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricing.FeaturedOfferSegment {
    public enum CustomerMembership: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prime
        case nonPrime
        case `default`
        case other(String)
    }
}
