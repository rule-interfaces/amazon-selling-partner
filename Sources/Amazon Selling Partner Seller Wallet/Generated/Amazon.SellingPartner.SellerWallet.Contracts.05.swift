public import Amazon_Selling_Partner_Seller_Wallet_Types
public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Decimal
public import JSON_Macros

extension AmazonSellingPartnerSellerWalletContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TransferSchedules: TransferSchedules.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.ListQuery
            ) async throws(Amazon.SellingPartner.SellerWallet.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.ListHeaders, Amazon.SellingPartner.SellerWallet.TransferScheduleListing>
            func create(
                _ query: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.CreateQuery,
                _ headers: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.CreateHeaders,
                _ request: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Create
            ) async throws(Amazon.SellingPartner.SellerWallet.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.CreateHeaders, Amazon.SellingPartner.SellerWallet.TransferSchedule>
            func update(
                _ query: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.UpdateQuery,
                _ headers: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.UpdateHeaders,
                _ request: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Update
            ) async throws(Amazon.SellingPartner.SellerWallet.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.UpdateHeaders, Amazon.SellingPartner.SellerWallet.TransferSchedule>
            func get(
                transferScheduleId: String,
                _ query: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.GetQuery
            ) async throws(Amazon.SellingPartner.SellerWallet.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.GetHeaders, Amazon.SellingPartner.SellerWallet.TransferSchedule>
            func delete(
                transferScheduleId: String,
                _ query: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.DeleteQuery
            ) async throws(Amazon.SellingPartner.SellerWallet.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.DeleteHeaders, Amazon.SellingPartner.SellerWallet.DeleteTransferSchedule>
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules: HTTP.Interface {}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "finances/transfers/wallet/2024-03-01/transferSchedules"
        HTTP.Query.form(AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.SellingPartner.SellerWallet.TransferScheduleListing.Codec>
            >,
            Amazon.SellingPartner.SellerWallet.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.SellingPartner.SellerWallet.TransferScheduleListing.coder)
            ),
            or: Amazon.SellingPartner.SellerWallet.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "finances/transfers/wallet/2024-03-01/transferSchedules"
        HTTP.Query.form(AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.CreateQuery.self)
        HTTP.Header.record(AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.SellingPartner.SellerWallet.TransferSchedule.Codec>
            >,
            Amazon.SellingPartner.SellerWallet.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.SellingPartner.SellerWallet.TransferSchedule.coder)
            ),
            or: Amazon.SellingPartner.SellerWallet.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "finances/transfers/wallet/2024-03-01/transferSchedules"
        HTTP.Query.form(AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.UpdateQuery.self)
        HTTP.Header.record(AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.UpdateHeaders.self)
        HTTP.Body.json(AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Amazon.SellingPartner.SellerWallet.TransferSchedule.Codec>
            >,
            Amazon.SellingPartner.SellerWallet.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Amazon.SellingPartner.SellerWallet.TransferSchedule.coder)
            ),
            or: Amazon.SellingPartner.SellerWallet.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "finances/transfers/wallet/2024-03-01/transferSchedules"
        \.transferScheduleId
        HTTP.Query.form(AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.SellingPartner.SellerWallet.TransferSchedule.Codec>
            >,
            Amazon.SellingPartner.SellerWallet.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.SellingPartner.SellerWallet.TransferSchedule.coder)
            ),
            or: Amazon.SellingPartner.SellerWallet.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "finances/transfers/wallet/2024-03-01/transferSchedules"
        \.transferScheduleId
        HTTP.Query.form(AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.DeleteQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<Amazon.SellingPartner.SellerWallet.DeleteTransferSchedule.Codec>
            >,
            Amazon.SellingPartner.SellerWallet.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.DeleteHeaders.self),
                HTTP.Reply.JSON(Amazon.SellingPartner.SellerWallet.DeleteTransferSchedule.coder)
            ),
            or: Amazon.SellingPartner.SellerWallet.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules {
    public enum Request {}
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("accountId")
        public var accountId: String
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(accountId: String, marketplaceId: String, nextPageToken: String? = nil) {
            self.accountId = accountId
            self.marketplaceId = marketplaceId
            self.nextPageToken = nextPageToken
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String

        public init(marketplaceId: String) {
            self.marketplaceId = marketplaceId
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var destAccountDigitalSignature: String
        public var amountDigitalSignature: String

        public init(destAccountDigitalSignature: String, amountDigitalSignature: String) {
            self.destAccountDigitalSignature = destAccountDigitalSignature
            self.amountDigitalSignature = amountDigitalSignature
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("sourceAccountId")
        public var sourceAccountId: String
        @Named("sourceCurrencyCode")
        public var sourceCurrencyCode: String
        @Named("destinationAccountId")
        public var destinationAccountId: String
        @Named("destinationTransactionInstrument")
        public var destinationTransactionInstrument: Amazon.SellingPartner.SellerWallet.TransactionInstrumentDetails
        @Named("transactionType")
        public var transactionType: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Create.TransactionType
        @Named("transferScheduleInformation")
        public var transferScheduleInformation: Amazon.SellingPartner.SellerWallet.TransferScheduleInformation
        @Named("paymentPreference")
        public var paymentPreference: Amazon.SellingPartner.SellerWallet.PaymentPreference
        @Named("transferScheduleStatus")
        public var transferScheduleStatus: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Create.TransferScheduleStatus?

        public init(
            sourceAccountId: String,
            sourceCurrencyCode: String,
            destinationAccountId: String,
            destinationTransactionInstrument: Amazon.SellingPartner.SellerWallet.TransactionInstrumentDetails,
            transactionType: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Create.TransactionType,
            transferScheduleInformation: Amazon.SellingPartner.SellerWallet.TransferScheduleInformation,
            paymentPreference: Amazon.SellingPartner.SellerWallet.PaymentPreference,
            transferScheduleStatus: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Create.TransferScheduleStatus? = nil
        ) {
            self.sourceAccountId = sourceAccountId
            self.sourceCurrencyCode = sourceCurrencyCode
            self.destinationAccountId = destinationAccountId
            self.destinationTransactionInstrument = destinationTransactionInstrument
            self.transactionType = transactionType
            self.transferScheduleInformation = transferScheduleInformation
            self.paymentPreference = paymentPreference
            self.transferScheduleStatus = transferScheduleStatus
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String

        public init(marketplaceId: String) {
            self.marketplaceId = marketplaceId
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var destAccountDigitalSignature: String
        public var amountDigitalSignature: String

        public init(destAccountDigitalSignature: String, amountDigitalSignature: String) {
            self.destAccountDigitalSignature = destAccountDigitalSignature
            self.amountDigitalSignature = amountDigitalSignature
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("transferScheduleId")
        public var transferScheduleId: String
        @Named("transactionType")
        public var transactionType: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Update.TransactionType
        @Named("transactionDestinationAccount")
        public var transactionDestinationAccount: Amazon.SellingPartner.SellerWallet.TransactionAccount
        @Named("transferScheduleStatus")
        public var transferScheduleStatus: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Update.TransferScheduleStatus
        @Named("transferScheduleInformation")
        public var transferScheduleInformation: Amazon.SellingPartner.SellerWallet.TransferScheduleInformation
        @Named("transferScheduleFailures")
        public var transferScheduleFailures: [Amazon.SellingPartner.SellerWallet.TransferScheduleFailures]
        @Named("transactionSourceAccount")
        public var transactionSourceAccount: Amazon.SellingPartner.SellerWallet.TransactionAccount?
        @Named("paymentPreference")
        public var paymentPreference: Amazon.SellingPartner.SellerWallet.PaymentPreference?

        public init(
            transferScheduleId: String,
            transactionType: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Update.TransactionType,
            transactionDestinationAccount: Amazon.SellingPartner.SellerWallet.TransactionAccount,
            transferScheduleStatus: AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Update.TransferScheduleStatus,
            transferScheduleInformation: Amazon.SellingPartner.SellerWallet.TransferScheduleInformation,
            transferScheduleFailures: [Amazon.SellingPartner.SellerWallet.TransferScheduleFailures],
            transactionSourceAccount: Amazon.SellingPartner.SellerWallet.TransactionAccount? = nil,
            paymentPreference: Amazon.SellingPartner.SellerWallet.PaymentPreference? = nil
        ) {
            self.transferScheduleId = transferScheduleId
            self.transactionType = transactionType
            self.transactionDestinationAccount = transactionDestinationAccount
            self.transferScheduleStatus = transferScheduleStatus
            self.transferScheduleInformation = transferScheduleInformation
            self.transferScheduleFailures = transferScheduleFailures
            self.transactionSourceAccount = transactionSourceAccount
            self.paymentPreference = paymentPreference
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String

        public init(marketplaceId: String) {
            self.marketplaceId = marketplaceId
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String

        public init(marketplaceId: String) {
            self.marketplaceId = marketplaceId
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules {
    public enum Reply {}
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RateLimit-Limit")
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.CreateHeaders {
    public static var names: [String] { ["destAccountDigitalSignature", "amountDigitalSignature"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(destAccountDigitalSignature: values.destAccountDigitalSignature, amountDigitalSignature: values.amountDigitalSignature)
    }

    public var values: Values { .init(destAccountDigitalSignature: destAccountDigitalSignature, amountDigitalSignature: amountDigitalSignature) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("destAccountDigitalSignature")
        public var destAccountDigitalSignature: String
        @Named("amountDigitalSignature")
        public var amountDigitalSignature: String

        public init(destAccountDigitalSignature: String, amountDigitalSignature: String) {
            self.destAccountDigitalSignature = destAccountDigitalSignature
            self.amountDigitalSignature = amountDigitalSignature
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Create.TransactionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREDIT": .credit
            case "DEBIT": .debit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "CREDIT"
        case .debit: "DEBIT"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Create.TransferScheduleStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            case "EXPIRED": .expired
            case "DELETED": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .expired: "EXPIRED"
        case .deleted: "DELETED"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Create {
    public enum TransactionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case other(String)
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Create {
    public enum TransferScheduleStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case expired
        case deleted
        case other(String)
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RateLimit-Limit")
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.UpdateHeaders {
    public static var names: [String] { ["destAccountDigitalSignature", "amountDigitalSignature"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(destAccountDigitalSignature: values.destAccountDigitalSignature, amountDigitalSignature: values.amountDigitalSignature)
    }

    public var values: Values { .init(destAccountDigitalSignature: destAccountDigitalSignature, amountDigitalSignature: amountDigitalSignature) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("destAccountDigitalSignature")
        public var destAccountDigitalSignature: String
        @Named("amountDigitalSignature")
        public var amountDigitalSignature: String

        public init(destAccountDigitalSignature: String, amountDigitalSignature: String) {
            self.destAccountDigitalSignature = destAccountDigitalSignature
            self.amountDigitalSignature = amountDigitalSignature
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Update.TransactionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREDIT": .credit
            case "DEBIT": .debit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "CREDIT"
        case .debit: "DEBIT"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Update.TransferScheduleStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            case "EXPIRED": .expired
            case "DELETED": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .expired: "EXPIRED"
        case .deleted: "DELETED"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Update {
    public enum TransactionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case other(String)
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Request.Update {
    public enum TransferScheduleStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case expired
        case deleted
        case other(String)
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.UpdateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RateLimit-Limit")
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RateLimit-Limit")
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.DeleteHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferSchedules.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RateLimit-Limit")
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}
