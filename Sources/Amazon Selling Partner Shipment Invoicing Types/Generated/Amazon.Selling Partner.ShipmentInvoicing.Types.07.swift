import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ShipmentInvoicing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentInvoiceStatusInfo: Hashable, Sendable, JSON.Coded {
        @Named("AmazonShipmentId")
        public var amazonShipmentId: String?
        @Named("InvoiceStatus")
        public var invoiceStatus: Amazon.`Selling Partner`.ShipmentInvoicing.ShipmentInvoiceStatusInfo.InvoiceStatus?

        public init(amazonShipmentId: String? = nil, invoiceStatus: Amazon.`Selling Partner`.ShipmentInvoicing.ShipmentInvoiceStatusInfo.InvoiceStatus? = nil) {
            self.amazonShipmentId = amazonShipmentId
            self.invoiceStatus = invoiceStatus
        }
    }
}

extension Amazon.`Selling Partner`.ShipmentInvoicing.ShipmentInvoiceStatusInfo.InvoiceStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Processing": .processing
            case "Accepted": .accepted
            case "Errored": .errored
            case "NotFound": .notFound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .processing: "Processing"
        case .accepted: "Accepted"
        case .errored: "Errored"
        case .notFound: "NotFound"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ShipmentInvoicing.ShipmentInvoiceStatusInfo {
    public enum InvoiceStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case processing
        case accepted
        case errored
        case notFound
        case other(String)
    }
}
