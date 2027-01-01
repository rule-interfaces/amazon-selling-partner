public import Amazon_Selling_Partner_A_Plus_Content_Types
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

extension AmazonSellingPartnerAPlusContentContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ContentAsinValidations: ContentAsinValidations.Interface, Sendable {
        public protocol Interface {
            func validate(
                _ query: AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Request.ValidateQuery,
                _ request: AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Request.Validate
            ) async throws(Amazon.`Selling Partner`.APlusContent.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Reply.ValidateHeaders,
                    Amazon.`Selling Partner`.APlusContent.ValidateContentDocumentAsinRelationsResponse
                >
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations: HTTP.Interface {}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Validate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "aplus/2020-11-01/contentAsinValidations"
        HTTP.Query.form(AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Request.ValidateQuery.self)
        HTTP.Body.json(AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Request.Validate.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Reply.ValidateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.APlusContent.ValidateContentDocumentAsinRelationsResponse.Codec>
            >,
            Amazon.`Selling Partner`.APlusContent.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Reply.ValidateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.APlusContent.ValidateContentDocumentAsinRelationsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.APlusContent.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations {
    public enum Request {}
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ValidateQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("asinSet")
        public var asinSet: Amazon.`Selling Partner`.APlusContent.Joined<String>?

        public init(marketplaceId: String, asinSet: Amazon.`Selling Partner`.APlusContent.Joined<String>? = nil) {
            self.marketplaceId = marketplaceId
            self.asinSet = asinSet
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Validate: Hashable, Sendable, JSON.Coded {
        @Named("contentDocument")
        public var contentDocument: Amazon.`Selling Partner`.APlusContent.ContentDocument

        public init(contentDocument: Amazon.`Selling Partner`.APlusContent.ContentDocument) {
            self.contentDocument = contentDocument
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations {
    public enum Reply {}
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Reply {
    public struct ValidateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Reply.ValidateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Reply.ValidateHeaders {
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
