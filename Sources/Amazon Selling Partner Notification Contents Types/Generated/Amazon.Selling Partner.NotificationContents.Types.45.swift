import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxInvoiceIssuanceEligibilityStatusChangePayload: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        public var operation: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChangePayload.Operation
        public var status: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChangePayload.Status
        public var message: [Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChangePayload.Message]?

        public init(
            marketplaceId: String,
            operation: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChangePayload.Operation,
            status: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChangePayload.Status,
            message: [Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChangePayload.Message]? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.operation = operation
            self.status = status
            self.message = message
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChangePayload.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inbound": .inbound
            case "outbound-fba-offers": .outboundFbaOffers
            case "c-returns": .cReturns
            case "removals": .removals
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inbound: "inbound"
        case .outboundFbaOffers: "outbound-fba-offers"
        case .cReturns: "c-returns"
        case .removals: "removals"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChangePayload.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "ALLOWED": .allowed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "BLOCKED"
        case .allowed: "ALLOWED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChangePayload.Message.Locale {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "en-US": .enUs
            case "pt-BR": .ptBr
            case "es-MX": .esMx
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enUs: "en-US"
        case .ptBr: "pt-BR"
        case .esMx: "es-MX"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChangePayload.Message {
    public enum Locale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enUs
        case ptBr
        case esMx
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChangePayload {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbound
        case outboundFbaOffers
        case cReturns
        case removals
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChangePayload {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case allowed
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChangePayload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var locale: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChangePayload.Message.Locale
        public var text: String

        public init(locale: Amazon.`Selling Partner`.NotificationContents.TaxInvoiceIssuanceEligibilityStatusChangePayload.Message.Locale, text: String) {
            self.locale = locale
            self.text = text
        }
    }
}
