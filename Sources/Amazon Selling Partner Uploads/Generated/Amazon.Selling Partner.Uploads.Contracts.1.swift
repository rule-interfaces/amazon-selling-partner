public import Amazon_Selling_Partner_Uploads_Types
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

extension AmazonSellingPartnerUploadsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UploadDestinations: UploadDestinations.Interface, Sendable {
        public protocol Interface {
            func create(
                resource: String,
                _ query: AmazonSellingPartnerUploadsContracts.API.UploadDestinations.Request.CreateQuery
            ) async throws(Amazon.`Selling Partner`.Uploads.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerUploadsContracts.API.UploadDestinations.Reply.CreateHeaders, Amazon.`Selling Partner`.Uploads.CreateUploadDestinationResponse>
        }
    }
}

extension AmazonSellingPartnerUploadsContracts.API.UploadDestinations: HTTP.Interface {}

extension AmazonSellingPartnerUploadsContracts.API.UploadDestinations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "uploads/2020-11-01/uploadDestinations"
        \.resource
        HTTP.Query.form(AmazonSellingPartnerUploadsContracts.API.UploadDestinations.Request.CreateQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerUploadsContracts.API.UploadDestinations.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Uploads.CreateUploadDestinationResponse.Codec>
            >,
            Amazon.`Selling Partner`.Uploads.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerUploadsContracts.API.UploadDestinations.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Uploads.CreateUploadDestinationResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Uploads.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerUploadsContracts.API.UploadDestinations {
    public enum Request {}
}

extension AmazonSellingPartnerUploadsContracts.API.UploadDestinations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.Uploads.Joined<String>
        @Named("contentMD5")
        public var contentMd5: String
        @Named("contentType")
        public var contentType: String?

        public init(marketplaceIds: Amazon.`Selling Partner`.Uploads.Joined<String>, contentMd5: String, contentType: String? = nil) {
            self.marketplaceIds = marketplaceIds
            self.contentMd5 = contentMd5
            self.contentType = contentType
        }
    }
}

extension AmazonSellingPartnerUploadsContracts.API.UploadDestinations {
    public enum Reply {}
}

extension AmazonSellingPartnerUploadsContracts.API.UploadDestinations.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerUploadsContracts.API.UploadDestinations.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerUploadsContracts.API.UploadDestinations.Reply.CreateHeaders {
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
