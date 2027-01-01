import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.DeliveryShipmentInvoicing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInvoiceStatusResponse: Hashable, Sendable, JSON.Coded {
        @Named("amazonOrderId")
        public var amazonOrderId: String?
        @Named("amazonShipmentId")
        public var amazonShipmentId: String?
        @Named("invoiceStatus")
        public var invoiceStatus: Amazon.`Selling Partner`.DeliveryShipmentInvoicing.GetInvoiceStatusResponse.InvoiceStatus?
        @Named("orderInvoicingStatus")
        public var orderInvoicingStatus: Amazon.`Selling Partner`.DeliveryShipmentInvoicing.GetInvoiceStatusResponse.OrderInvoicingStatus?
        public var invoices: [Amazon.`Selling Partner`.DeliveryShipmentInvoicing.InvoiceStatus]?
        public var errors: [Amazon.`Selling Partner`.DeliveryShipmentInvoicing.Error]?

        public init(
            amazonOrderId: String? = nil,
            amazonShipmentId: String? = nil,
            invoiceStatus: Amazon.`Selling Partner`.DeliveryShipmentInvoicing.GetInvoiceStatusResponse.InvoiceStatus? = nil,
            orderInvoicingStatus: Amazon.`Selling Partner`.DeliveryShipmentInvoicing.GetInvoiceStatusResponse.OrderInvoicingStatus? = nil,
            invoices: [Amazon.`Selling Partner`.DeliveryShipmentInvoicing.InvoiceStatus]? = nil,
            errors: [Amazon.`Selling Partner`.DeliveryShipmentInvoicing.Error]? = nil
        ) {
            self.amazonOrderId = amazonOrderId
            self.amazonShipmentId = amazonShipmentId
            self.invoiceStatus = invoiceStatus
            self.orderInvoicingStatus = orderInvoicingStatus
            self.invoices = invoices
            self.errors = errors
        }
    }
}

extension Amazon.`Selling Partner`.DeliveryShipmentInvoicing.GetInvoiceStatusResponse.InvoiceStatus {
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

extension Amazon.`Selling Partner`.DeliveryShipmentInvoicing.GetInvoiceStatusResponse.OrderInvoicingStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Processing": .processing
            case "Accepted": .accepted
            case "PartiallyAccepted": .partiallyAccepted
            case "Rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .processing: "Processing"
        case .accepted: "Accepted"
        case .partiallyAccepted: "PartiallyAccepted"
        case .rejected: "Rejected"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.DeliveryShipmentInvoicing.GetInvoiceStatusResponse {
    public enum InvoiceStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case processing
        case accepted
        case errored
        case notFound
        case other(String)
    }
}

extension Amazon.`Selling Partner`.DeliveryShipmentInvoicing.GetInvoiceStatusResponse {
    public enum OrderInvoicingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case processing
        case accepted
        case partiallyAccepted
        case rejected
        case other(String)
    }
}
