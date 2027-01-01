public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Feeds {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Feed: Hashable, Sendable, JSON.Coded {
        @Named("feedId")
        public var feedId: String
        @Named("feedType")
        public var feedType: String
        @Named("createdTime")
        public var createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("processingStatus")
        public var processingStatus: Amazon.`Selling Partner`.Feeds.Feed.ProcessingStatus
        @Named("marketplaceIds")
        public var marketplaceIds: [String]?
        @Named("processingStartTime")
        public var processingStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("processingEndTime")
        public var processingEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("resultFeedDocumentId")
        public var resultFeedDocumentId: String?

        public init(
            feedId: String,
            feedType: String,
            createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            processingStatus: Amazon.`Selling Partner`.Feeds.Feed.ProcessingStatus,
            marketplaceIds: [String]? = nil,
            processingStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            processingEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            resultFeedDocumentId: String? = nil
        ) {
            self.feedId = feedId
            self.feedType = feedType
            self.createdTime = createdTime
            self.processingStatus = processingStatus
            self.marketplaceIds = marketplaceIds
            self.processingStartTime = processingStartTime
            self.processingEndTime = processingEndTime
            self.resultFeedDocumentId = resultFeedDocumentId
        }
    }
}

extension Amazon.`Selling Partner`.Feeds.Feed.ProcessingStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CANCELLED": .cancelled
            case "DONE": .done
            case "FATAL": .fatal
            case "IN_PROGRESS": .inProgress
            case "IN_QUEUE": .inQueue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancelled: "CANCELLED"
        case .done: "DONE"
        case .fatal: "FATAL"
        case .inProgress: "IN_PROGRESS"
        case .inQueue: "IN_QUEUE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Feeds.Feed {
    public enum ProcessingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancelled
        case done
        case fatal
        case inProgress
        case inQueue
        case other(String)
    }
}
