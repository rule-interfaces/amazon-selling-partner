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

extension AmazonSellingPartnerSellerWalletContracts.API.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Balance: Balance.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: AmazonSellingPartnerSellerWalletContracts.API.Accounts.Balance.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.SellerWallet.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerSellerWalletContracts.API.Accounts.Balance.Reply.ListHeaders, Amazon.`Selling Partner`.SellerWallet.BalanceListing>
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.Accounts.Balance: HTTP.Interface {}

extension AmazonSellingPartnerSellerWalletContracts.API.Accounts.Balance.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "finances/transfers/wallet/2024-03-01/accounts"
        \.accountId
        "balance"
        HTTP.Query.form(AmazonSellingPartnerSellerWalletContracts.API.Accounts.Balance.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerSellerWalletContracts.API.Accounts.Balance.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.SellerWallet.BalanceListing.Codec>
            >,
            Amazon.`Selling Partner`.SellerWallet.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerSellerWalletContracts.API.Accounts.Balance.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.SellerWallet.BalanceListing.coder)
            ),
            or: Amazon.`Selling Partner`.SellerWallet.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.Accounts.Balance {
    public enum Request {}
}

extension AmazonSellingPartnerSellerWalletContracts.API.Accounts.Balance.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String

        public init(marketplaceId: String) {
            self.marketplaceId = marketplaceId
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.Accounts.Balance {
    public enum Reply {}
}

extension AmazonSellingPartnerSellerWalletContracts.API.Accounts.Balance.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSellerWalletContracts.API.Accounts.Balance.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSellerWalletContracts.API.Accounts.Balance.Reply.ListHeaders {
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
