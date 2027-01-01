public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentMetadata: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("marketplaceId")
        public var marketplaceId: String
        public var status: Amazon.`Selling Partner`.APlusContent.ContentMetadata.Status
        @Named("badgeSet")
        public var badgeSet: [Amazon.`Selling Partner`.APlusContent.ContentMetadata.BadgeSet]
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            name: String,
            marketplaceId: String,
            status: Amazon.`Selling Partner`.APlusContent.ContentMetadata.Status,
            badgeSet: [Amazon.`Selling Partner`.APlusContent.ContentMetadata.BadgeSet],
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.name = name
            self.marketplaceId = marketplaceId
            self.status = status
            self.badgeSet = badgeSet
            self.updateTime = updateTime
        }
    }
}

extension Amazon.`Selling Partner`.APlusContent.ContentMetadata.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "DRAFT": .draft
            case "REJECTED": .rejected
            case "SUBMITTED": .submitted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .draft: "DRAFT"
        case .rejected: "REJECTED"
        case .submitted: "SUBMITTED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.APlusContent.ContentMetadata.BadgeSet {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BULK": .bulk
            case "GENERATED": .generated
            case "LAUNCHPAD": .launchpad
            case "PREMIUM": .premium
            case "STANDARD": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bulk: "BULK"
        case .generated: "GENERATED"
        case .launchpad: "LAUNCHPAD"
        case .premium: "PREMIUM"
        case .standard: "STANDARD"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.APlusContent.ContentMetadata {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case draft
        case rejected
        case submitted
        case other(String)
    }
}

extension Amazon.`Selling Partner`.APlusContent.ContentMetadata {
    public enum BadgeSet: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bulk
        case generated
        case launchpad
        case premium
        case standard
        case other(String)
    }
}
