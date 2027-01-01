import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelatedMedia: Hashable, Sendable, JSON.Coded {
        @Named("associationType")
        public var associationType: String
        public var title: String
        public var status: [Amazon.`Selling Partner`.APlusContent.RelatedMedia.Status]
        public var media: Amazon.`Selling Partner`.APlusContent.MediaInfo
        public var issues: [Amazon.`Selling Partner`.APlusContent.Issue]?

        public init(
            associationType: String,
            title: String,
            status: [Amazon.`Selling Partner`.APlusContent.RelatedMedia.Status],
            media: Amazon.`Selling Partner`.APlusContent.MediaInfo,
            issues: [Amazon.`Selling Partner`.APlusContent.Issue]? = nil
        ) {
            self.associationType = associationType
            self.title = title
            self.status = status
            self.media = media
            self.issues = issues
        }
    }
}

extension Amazon.`Selling Partner`.APlusContent.RelatedMedia.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING_PROCESSING": .pendingProcessing
            case "PENDING_REVIEW": .pendingReview
            case "UNABLE_TO_PROCESS": .unableToProcess
            case "NOT_APPROVED": .notApproved
            case "AVAILABLE": .available
            case "PENDING_AMAZON": .pendingAmazon
            case "PENDING_SELLING_PARTNER": .pendingSellingPartner
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pendingProcessing: "PENDING_PROCESSING"
        case .pendingReview: "PENDING_REVIEW"
        case .unableToProcess: "UNABLE_TO_PROCESS"
        case .notApproved: "NOT_APPROVED"
        case .available: "AVAILABLE"
        case .pendingAmazon: "PENDING_AMAZON"
        case .pendingSellingPartner: "PENDING_SELLING_PARTNER"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.APlusContent.RelatedMedia {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pendingProcessing
        case pendingReview
        case unableToProcess
        case notApproved
        case available
        case pendingAmazon
        case pendingSellingPartner
        case other(String)
    }
}
