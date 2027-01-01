public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.DataKiosk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("queryId")
        public var queryId: String
        public var query: String
        @Named("createdTime")
        public var createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("processingStatus")
        public var processingStatus: Amazon.`Selling Partner`.DataKiosk.Query.ProcessingStatus
        @Named("processingStartTime")
        public var processingStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("processingEndTime")
        public var processingEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dataDocumentId")
        public var dataDocumentId: String?
        @Named("errorDocumentId")
        public var errorDocumentId: String?
        public var pagination: Amazon.`Selling Partner`.DataKiosk.Query.Pagination?

        public init(
            queryId: String,
            query: String,
            createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            processingStatus: Amazon.`Selling Partner`.DataKiosk.Query.ProcessingStatus,
            processingStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            processingEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dataDocumentId: String? = nil,
            errorDocumentId: String? = nil,
            pagination: Amazon.`Selling Partner`.DataKiosk.Query.Pagination? = nil
        ) {
            self.queryId = queryId
            self.query = query
            self.createdTime = createdTime
            self.processingStatus = processingStatus
            self.processingStartTime = processingStartTime
            self.processingEndTime = processingEndTime
            self.dataDocumentId = dataDocumentId
            self.errorDocumentId = errorDocumentId
            self.pagination = pagination
        }
    }
}

extension Amazon.`Selling Partner`.DataKiosk.Query.ProcessingStatus {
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

extension Amazon.`Selling Partner`.DataKiosk.Query {
    public enum ProcessingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancelled
        case done
        case fatal
        case inProgress
        case inQueue
        case other(String)
    }
}

extension Amazon.`Selling Partner`.DataKiosk.Query {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        @Named("nextToken")
        public var nextToken: String?

        public init(nextToken: String? = nil) {
            self.nextToken = nextToken
        }
    }
}
