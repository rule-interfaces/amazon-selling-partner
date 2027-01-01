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
import JSON
import JSON_Decimal

extension AmazonSellingPartnerSellerWalletContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TransferPreview: TransferPreview.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: AmazonSellingPartnerSellerWalletContracts.API.TransferPreview.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.SellerWallet.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.TransferPreview.Reply.GetHeaders, Amazon.`Selling Partner`.SellerWallet.TransferRatePreview>
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferPreview: HTTP.Interface {}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferPreview.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "finances/transfers/wallet/2024-03-01/transferPreview"
        HTTP.Query.form(AmazonSellingPartnerSellerWalletContracts.API.TransferPreview.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerSellerWalletContracts.API.TransferPreview.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.SellerWallet.TransferRatePreview.Codec>
            >,
            Amazon.`Selling Partner`.SellerWallet.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerSellerWalletContracts.API.TransferPreview.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.SellerWallet.TransferRatePreview.coder)
            ),
            or: Amazon.`Selling Partner`.SellerWallet.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferPreview {
    public enum Request {}
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferPreview.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("sourceCountryCode")
        public var sourceCountryCode: String
        @Named("sourceCurrencyCode")
        public var sourceCurrencyCode: String
        @Named("destinationCountryCode")
        public var destinationCountryCode: String
        @Named("destinationCurrencyCode")
        public var destinationCurrencyCode: String
        @Named("baseAmount")
        public var baseAmount: Coder::Coder.Text<Decimal::Decimal.Format128>
        @Named("marketplaceId")
        public var marketplaceId: String

        public init(
            sourceCountryCode: String,
            sourceCurrencyCode: String,
            destinationCountryCode: String,
            destinationCurrencyCode: String,
            baseAmount: Coder::Coder.Text<Decimal::Decimal.Format128>,
            marketplaceId: String
        ) {
            self.sourceCountryCode = sourceCountryCode
            self.sourceCurrencyCode = sourceCurrencyCode
            self.destinationCountryCode = destinationCountryCode
            self.destinationCurrencyCode = destinationCurrencyCode
            self.baseAmount = baseAmount
            self.marketplaceId = marketplaceId
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferPreview {
    public enum Reply {}
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferPreview.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferPreview.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSellerWalletContracts.API.TransferPreview.Reply.GetHeaders {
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
