public import Amazon_Selling_Partner_Seller_Wallet_Types
public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension AmazonSellingPartnerSellerWalletContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transactions: Transactions.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.SellerWallet.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply.ListHeaders, Amazon.`Selling Partner`.SellerWallet.TransactionListing>
            func create(
                _ query: AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.CreateQuery,
                _ headers: AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.CreateHeaders,
                _ request: AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.Create
            ) async throws(Amazon.`Selling Partner`.SellerWallet.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply.CreateHeaders, Amazon.`Selling Partner`.SellerWallet.CreateTransactionResponse>
            func get(
                transactionId: String,
                _ query: AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.SellerWallet.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply.GetHeaders, Amazon.`Selling Partner`.SellerWallet.Transaction>
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.Transactions: HTTP.Interface {}

extension AmazonSellingPartnerSellerWalletContracts.API.Transactions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "finances/transfers/wallet/2024-03-01/transactions"
        HTTP.Query.form(AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.SellerWallet.TransactionListing.Codec>
            >,
            Amazon.`Selling Partner`.SellerWallet.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.SellerWallet.TransactionListing.coder)
            ),
            or: Amazon.`Selling Partner`.SellerWallet.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.Transactions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "finances/transfers/wallet/2024-03-01/transactions"
        HTTP.Query.form(AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.CreateQuery.self)
        HTTP.Header.record(AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.SellerWallet.CreateTransactionResponse.Codec>
            >,
            Amazon.`Selling Partner`.SellerWallet.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.SellerWallet.CreateTransactionResponse.coder)
            ),
            or: Amazon.`Selling Partner`.SellerWallet.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.Transactions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "finances/transfers/wallet/2024-03-01/transactions"
        \.transactionId
        HTTP.Query.form(AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.SellerWallet.Transaction.Codec>
            >,
            Amazon.`Selling Partner`.SellerWallet.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.SellerWallet.Transaction.coder)
            ),
            or: Amazon.`Selling Partner`.SellerWallet.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.Transactions {
    public enum Request {}
}

extension AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request {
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

extension AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String

        public init(marketplaceId: String) {
            self.marketplaceId = marketplaceId
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var destAccountDigitalSignature: String
        public var amountDigitalSignature: String

        public init(destAccountDigitalSignature: String, amountDigitalSignature: String) {
            self.destAccountDigitalSignature = destAccountDigitalSignature
            self.amountDigitalSignature = amountDigitalSignature
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("sourceAccountId")
        public var sourceAccountId: String
        @Named("destinationTransactionInstrument")
        public var destinationTransactionInstrument: Amazon.`Selling Partner`.SellerWallet.TransactionInstrumentDetails
        @Named("sourceAmount")
        public var sourceAmount: Amazon.`Selling Partner`.SellerWallet.Currency
        @Named("requestTime")
        public var requestTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("destinationAccountId")
        public var destinationAccountId: String?
        @Named("transactionDescription")
        public var transactionDescription: String?
        @Named("customerPaymentReference")
        public var customerPaymentReference: String?
        @Named("payeeContactInformation")
        public var payeeContactInformation: Amazon.`Selling Partner`.SellerWallet.PayeeContactInformation?
        @Named("transferRateDetails")
        public var transferRateDetails: Amazon.`Selling Partner`.SellerWallet.TransferRatePreview?

        @inline(never)
        public init(
            sourceAccountId: String,
            destinationTransactionInstrument: Amazon.`Selling Partner`.SellerWallet.TransactionInstrumentDetails,
            sourceAmount: Amazon.`Selling Partner`.SellerWallet.Currency,
            requestTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            destinationAccountId: String? = nil,
            transactionDescription: String? = nil,
            customerPaymentReference: String? = nil,
            payeeContactInformation: Amazon.`Selling Partner`.SellerWallet.PayeeContactInformation? = nil,
            transferRateDetails: Amazon.`Selling Partner`.SellerWallet.TransferRatePreview? = nil
        ) {
            self.sourceAccountId = sourceAccountId
            self.destinationTransactionInstrument = destinationTransactionInstrument
            self.sourceAmount = sourceAmount
            self.requestTime = requestTime
            self.destinationAccountId = destinationAccountId
            self.transactionDescription = transactionDescription
            self.customerPaymentReference = customerPaymentReference
            self.payeeContactInformation = payeeContactInformation
            self.transferRateDetails = transferRateDetails
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String

        public init(marketplaceId: String) {
            self.marketplaceId = marketplaceId
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.Transactions {
    public enum Reply {}
}

extension AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply.ListHeaders {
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

extension AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.CreateHeaders {
    public static var names: [String] { ["destAccountDigitalSignature", "amountDigitalSignature"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(destAccountDigitalSignature: values.destAccountDigitalSignature, amountDigitalSignature: values.amountDigitalSignature)
    }

    public var values: Values { .init(destAccountDigitalSignature: destAccountDigitalSignature, amountDigitalSignature: amountDigitalSignature) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSellerWalletContracts.API.Transactions.Request.CreateHeaders {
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

extension AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply.CreateHeaders {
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

extension AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSellerWalletContracts.API.Transactions.Reply.GetHeaders {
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
