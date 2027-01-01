import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelatedIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("relatedIdentifierName")
        public var relatedIdentifierName: Amazon.`Selling Partner`.Finances.RelatedIdentifier.RelatedIdentifierName?
        @Named("relatedIdentifierValue")
        public var relatedIdentifierValue: String?

        public init(relatedIdentifierName: Amazon.`Selling Partner`.Finances.RelatedIdentifier.RelatedIdentifierName? = nil, relatedIdentifierValue: String? = nil) {
            self.relatedIdentifierName = relatedIdentifierName
            self.relatedIdentifierValue = relatedIdentifierValue
        }
    }
}

extension Amazon.`Selling Partner`.Finances.RelatedIdentifier.RelatedIdentifierName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ORDER_ID": .orderId
            case "SHIPMENT_ID": .shipmentId
            case "FINANCIAL_EVENT_GROUP_ID": .financialEventGroupId
            case "REFUND_ID": .refundId
            case "INVOICE_ID": .invoiceId
            case "DISBURSEMENT_ID": .disbursementId
            case "TRANSFER_ID": .transferId
            case "DEFERRED_TRANSACTION_ID": .deferredTransactionId
            case "RELEASE_TRANSACTION_ID": .releaseTransactionId
            case "SETTLEMENT_ID": .settlementId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .orderId: "ORDER_ID"
        case .shipmentId: "SHIPMENT_ID"
        case .financialEventGroupId: "FINANCIAL_EVENT_GROUP_ID"
        case .refundId: "REFUND_ID"
        case .invoiceId: "INVOICE_ID"
        case .disbursementId: "DISBURSEMENT_ID"
        case .transferId: "TRANSFER_ID"
        case .deferredTransactionId: "DEFERRED_TRANSACTION_ID"
        case .releaseTransactionId: "RELEASE_TRANSACTION_ID"
        case .settlementId: "SETTLEMENT_ID"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Finances.RelatedIdentifier {
    public enum RelatedIdentifierName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case orderId
        case shipmentId
        case financialEventGroupId
        case refundId
        case invoiceId
        case disbursementId
        case transferId
        case deferredTransactionId
        case releaseTransactionId
        case settlementId
        case other(String)
    }
}
