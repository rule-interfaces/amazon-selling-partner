import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxInvoiceExportStatusChangePayload: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("exportId")
        public var exportId: String
        public var status: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceExportStatusChangePayload.Status

        public init(marketplaceId: String, exportId: String, status: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceExportStatusChangePayload.Status) {
            self.marketplaceId = marketplaceId
            self.exportId = exportId
            self.status = status
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.TaxInvoiceExportStatusChangePayload.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DONE": .done
            case "ERROR": .error
            case "REQUESTED": .requested
            case "PROCESSING": .processing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .done: "DONE"
        case .error: "ERROR"
        case .requested: "REQUESTED"
        case .processing: "PROCESSING"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.TaxInvoiceExportStatusChangePayload {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case done
        case error
        case requested
        case processing
        case other(String)
    }
}
