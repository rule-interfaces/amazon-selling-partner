import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerSegment: Hashable, Sendable, JSON.Coded {
        @Named("segmentType")
        public var segmentType: Amazon.`Selling Partner`.Promotions.CustomerSegment.SegmentType
        @Named("segmentId")
        public var segmentId: String
        @Named("segmentDetails")
        public var segmentDetails: Amazon.`Selling Partner`.Promotions.CustomerSegmentDetails?

        public init(
            segmentType: Amazon.`Selling Partner`.Promotions.CustomerSegment.SegmentType,
            segmentId: String,
            segmentDetails: Amazon.`Selling Partner`.Promotions.CustomerSegmentDetails? = nil
        ) {
            self.segmentType = segmentType
            self.segmentId = segmentId
            self.segmentDetails = segmentDetails
        }
    }
}

extension Amazon.`Selling Partner`.Promotions.CustomerSegment.SegmentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BRAND": .brand
            case "PROGRAM": .program
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .brand: "BRAND"
        case .program: "PROGRAM"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Promotions.CustomerSegment {
    public enum SegmentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case brand
        case program
        case other(String)
    }
}
