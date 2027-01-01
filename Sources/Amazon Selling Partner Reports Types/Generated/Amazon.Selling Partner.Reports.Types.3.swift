public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Reports {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Report: Hashable, Sendable, JSON.Coded {
        @Named("reportId")
        public var reportId: String
        @Named("reportType")
        public var reportType: String
        @Named("createdTime")
        public var createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("processingStatus")
        public var processingStatus: Amazon.`Selling Partner`.Reports.Report.ProcessingStatus
        @Named("marketplaceIds")
        public var marketplaceIds: [String]?
        @Named("dataStartTime")
        public var dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dataEndTime")
        public var dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("reportScheduleId")
        public var reportScheduleId: String?
        @Named("processingStartTime")
        public var processingStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("processingEndTime")
        public var processingEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("reportDocumentId")
        public var reportDocumentId: String?

        public init(
            reportId: String,
            reportType: String,
            createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            processingStatus: Amazon.`Selling Partner`.Reports.Report.ProcessingStatus,
            marketplaceIds: [String]? = nil,
            dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            reportScheduleId: String? = nil,
            processingStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            processingEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            reportDocumentId: String? = nil
        ) {
            self.reportId = reportId
            self.reportType = reportType
            self.createdTime = createdTime
            self.processingStatus = processingStatus
            self.marketplaceIds = marketplaceIds
            self.dataStartTime = dataStartTime
            self.dataEndTime = dataEndTime
            self.reportScheduleId = reportScheduleId
            self.processingStartTime = processingStartTime
            self.processingEndTime = processingEndTime
            self.reportDocumentId = reportDocumentId
        }
    }
}

extension Amazon.`Selling Partner`.Reports.Report.ProcessingStatus {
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

extension Amazon.`Selling Partner`.Reports.Report {
    public enum ProcessingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancelled
        case done
        case fatal
        case inProgress
        case inQueue
        case other(String)
    }
}
