public import Amazon_Selling_Partner_Transfers_Types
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

extension AmazonSellingPartnerTransfersContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentMethods: PaymentMethods.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerTransfersContracts.API.PaymentMethods.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.Transfers.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerTransfersContracts.API.PaymentMethods.Reply.ListHeaders, Amazon.`Selling Partner`.Transfers.GetPaymentMethodsResponse>
        }
    }
}

extension AmazonSellingPartnerTransfersContracts.API.PaymentMethods: HTTP.Interface {}

extension AmazonSellingPartnerTransfersContracts.API.PaymentMethods.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "finances/transfers/2024-06-01/paymentMethods"
        HTTP.Query.form(AmazonSellingPartnerTransfersContracts.API.PaymentMethods.Request.ListQuery.self).minimum(1, "paymentMethodTypes") { $0.paymentMethodTypes?.elements.count }
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerTransfersContracts.API.PaymentMethods.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Transfers.GetPaymentMethodsResponse.Codec>
            >,
            Amazon.`Selling Partner`.Transfers.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerTransfersContracts.API.PaymentMethods.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Transfers.GetPaymentMethodsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Transfers.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerTransfersContracts.API.PaymentMethods {
    public enum Request {}
}

extension AmazonSellingPartnerTransfersContracts.API.PaymentMethods.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("paymentMethodTypes")
        public var paymentMethodTypes: Amazon.`Selling Partner`.Transfers.Joined<AmazonSellingPartnerTransfersContracts.API.PaymentMethods.Request.ListQuery.PaymentMethodTypes>?

        public init(
            marketplaceId: String,
            paymentMethodTypes: Amazon.`Selling Partner`.Transfers.Joined<AmazonSellingPartnerTransfersContracts.API.PaymentMethods.Request.ListQuery.PaymentMethodTypes>? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.paymentMethodTypes = paymentMethodTypes
        }
    }
}

extension AmazonSellingPartnerTransfersContracts.API.PaymentMethods {
    public enum Reply {}
}

extension AmazonSellingPartnerTransfersContracts.API.PaymentMethods.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerTransfersContracts.API.PaymentMethods.Request.ListQuery.PaymentMethodTypes {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerTransfersContracts.API.PaymentMethods.Request.ListQuery {
    public enum PaymentMethodTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bankAccount = "BANK_ACCOUNT"
        case card = "CARD"
        case sellerWallet = "SELLER_WALLET"
    }
}

extension AmazonSellingPartnerTransfersContracts.API.PaymentMethods.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerTransfersContracts.API.PaymentMethods.Reply.ListHeaders {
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
