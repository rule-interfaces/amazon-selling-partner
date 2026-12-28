public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.DeliveryShipmentInvoicing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceStatus: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Amazon.SellingPartner.DeliveryShipmentInvoicing.InvoiceStatus.Status

        public init(id: String, status: Amazon.SellingPartner.DeliveryShipmentInvoicing.InvoiceStatus.Status) {
            self.id = id
            self.status = status
        }
    }
}

extension Amazon.SellingPartner.DeliveryShipmentInvoicing.InvoiceStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Processing": .processing
            case "Accepted": .accepted
            case "Rejected": .rejected
            case "NotFound": .notFound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .processing: "Processing"
        case .accepted: "Accepted"
        case .rejected: "Rejected"
        case .notFound: "NotFound"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.DeliveryShipmentInvoicing.InvoiceStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case processing
        case accepted
        case rejected
        case notFound
        case other(String)
    }
}
