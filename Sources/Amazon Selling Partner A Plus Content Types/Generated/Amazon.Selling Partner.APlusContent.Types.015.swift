import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateMediaResponse: Hashable, Sendable, JSON.Coded {
        @Named("mediaId")
        public var mediaId: String
        @Named("mediaType")
        public var mediaType: Amazon.`Selling Partner`.APlusContent.UpdateMediaResponse.MediaType
        public var title: String
        public var status: [Amazon.`Selling Partner`.APlusContent.UpdateMediaResponse.Status]
        public var warnings: [Amazon.`Selling Partner`.APlusContent.Error]?
        public var descriptions: [Amazon.`Selling Partner`.APlusContent.Description]?
        @Named("mediaUrl")
        public var mediaUrl: String?
        public var issues: [Amazon.`Selling Partner`.APlusContent.Issue]?
        @Named("relatedMedia")
        public var relatedMedia: [Amazon.`Selling Partner`.APlusContent.RelatedMedia]?

        public init(
            mediaId: String,
            mediaType: Amazon.`Selling Partner`.APlusContent.UpdateMediaResponse.MediaType,
            title: String,
            status: [Amazon.`Selling Partner`.APlusContent.UpdateMediaResponse.Status],
            warnings: [Amazon.`Selling Partner`.APlusContent.Error]? = nil,
            descriptions: [Amazon.`Selling Partner`.APlusContent.Description]? = nil,
            mediaUrl: String? = nil,
            issues: [Amazon.`Selling Partner`.APlusContent.Issue]? = nil,
            relatedMedia: [Amazon.`Selling Partner`.APlusContent.RelatedMedia]? = nil
        ) {
            self.mediaId = mediaId
            self.mediaType = mediaType
            self.title = title
            self.status = status
            self.warnings = warnings
            self.descriptions = descriptions
            self.mediaUrl = mediaUrl
            self.issues = issues
            self.relatedMedia = relatedMedia
        }
    }
}

extension Amazon.`Selling Partner`.APlusContent.UpdateMediaResponse.MediaType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VIDEO": .video
            case "IMAGE": .image
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .video: "VIDEO"
        case .image: "IMAGE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.APlusContent.UpdateMediaResponse.Status {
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

extension Amazon.`Selling Partner`.APlusContent.UpdateMediaResponse {
    public enum MediaType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case video
        case image
        case other(String)
    }
}

extension Amazon.`Selling Partner`.APlusContent.UpdateMediaResponse {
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
