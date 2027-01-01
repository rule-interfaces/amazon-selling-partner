public import Amazon_Selling_Partner_Solicitations_Types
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

extension AmazonSellingPartnerSolicitationsContracts.API.Orders.Solicitations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProductReviewAndSellerFeedback: ProductReviewAndSellerFeedback.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                amazonOrderId: String,
                _ query: AmazonSellingPartnerSolicitationsContracts.API.Orders.Solicitations.ProductReviewAndSellerFeedback.RequestValues.CallAsFunctionQuery
            ) async throws(Amazon.`Selling Partner`.Solicitations.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerSolicitationsContracts.API.Orders.Solicitations.ProductReviewAndSellerFeedback.Reply.CallAsFunctionHeaders,
                    Amazon.`Selling Partner`.Solicitations.CreateProductReviewAndSellerFeedbackSolicitationResponse
                >
        }
    }
}

extension AmazonSellingPartnerSolicitationsContracts.API.Orders.Solicitations.ProductReviewAndSellerFeedback: HTTP.Interface {}

extension AmazonSellingPartnerSolicitationsContracts.API.Orders.Solicitations.ProductReviewAndSellerFeedback.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "solicitations/v1/orders"
        \.amazonOrderId
        "solicitations/productReviewAndSellerFeedback"
        HTTP.Query.form(AmazonSellingPartnerSolicitationsContracts.API.Orders.Solicitations.ProductReviewAndSellerFeedback.RequestValues.CallAsFunctionQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerSolicitationsContracts.API.Orders.Solicitations.ProductReviewAndSellerFeedback.Reply.CallAsFunctionHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Solicitations.CreateProductReviewAndSellerFeedbackSolicitationResponse.Codec>
            >,
            Amazon.`Selling Partner`.Solicitations.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerSolicitationsContracts.API.Orders.Solicitations.ProductReviewAndSellerFeedback.Reply.CallAsFunctionHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Solicitations.CreateProductReviewAndSellerFeedbackSolicitationResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Solicitations.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerSolicitationsContracts.API.Orders.Solicitations.ProductReviewAndSellerFeedback {
    public enum RequestValues {}
}

extension AmazonSellingPartnerSolicitationsContracts.API.Orders.Solicitations.ProductReviewAndSellerFeedback.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.Solicitations.Joined<String>

        public init(marketplaceIds: Amazon.`Selling Partner`.Solicitations.Joined<String>) {
            self.marketplaceIds = marketplaceIds
        }
    }
}

extension AmazonSellingPartnerSolicitationsContracts.API.Orders.Solicitations.ProductReviewAndSellerFeedback {
    public enum Reply {}
}

extension AmazonSellingPartnerSolicitationsContracts.API.Orders.Solicitations.ProductReviewAndSellerFeedback.Reply {
    public struct CallAsFunctionHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSolicitationsContracts.API.Orders.Solicitations.ProductReviewAndSellerFeedback.Reply.CallAsFunctionHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSolicitationsContracts.API.Orders.Solicitations.ProductReviewAndSellerFeedback.Reply.CallAsFunctionHeaders {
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
