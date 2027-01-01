public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Export: Hashable, Sendable, JSON.Coded {
        @Named("errorMessage")
        public var errorMessage: String?
        @Named("exportId")
        public var exportId: String?
        @Named("generateExportFinishedAt")
        public var generateExportFinishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("generateExportStartedAt")
        public var generateExportStartedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("invoicesDocumentIds")
        public var invoicesDocumentIds: [String]?
        public var status: Amazon.`Selling Partner`.Invoices.Export.Status?

        public init(
            errorMessage: String? = nil,
            exportId: String? = nil,
            generateExportFinishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            generateExportStartedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            invoicesDocumentIds: [String]? = nil,
            status: Amazon.`Selling Partner`.Invoices.Export.Status? = nil
        ) {
            self.errorMessage = errorMessage
            self.exportId = exportId
            self.generateExportFinishedAt = generateExportFinishedAt
            self.generateExportStartedAt = generateExportStartedAt
            self.invoicesDocumentIds = invoicesDocumentIds
            self.status = status
        }
    }
}

extension Amazon.`Selling Partner`.Invoices.Export.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REQUESTED": .requested
            case "PROCESSING": .processing
            case "DONE": .done
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requested: "REQUESTED"
        case .processing: "PROCESSING"
        case .done: "DONE"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Invoices.Export {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requested
        case processing
        case done
        case error
        case other(String)
    }
}
