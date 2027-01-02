public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxInvoiceIssuanceStatusPayload: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("invoiceId")
        public var invoiceId: String
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceStatusPayload.Status
        @Named("orderId")
        public var orderId: String?
        public var error: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceStatusPayload.Error?

        public init(
            marketplaceId: String,
            invoiceId: String,
            date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceStatusPayload.Status,
            orderId: String? = nil,
            error: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceStatusPayload.Error? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.invoiceId = invoiceId
            self.date = date
            self.status = status
            self.orderId = orderId
            self.error = error
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceStatusPayload.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUCCESS": .success
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "SUCCESS"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceStatusPayload {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case error
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceStatusPayload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        @Named("errorCode")
        public var errorCode: String
        @Named("govResponse")
        public var govResponse: String

        public init(errorCode: String, govResponse: String) {
            self.errorCode = errorCode
            self.govResponse = govResponse
        }
    }
}
