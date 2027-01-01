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
    public struct Media: Media.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: AmazonSellingPartnerAPlusContentContracts.API.Media.Request.Create
            ) async throws(Amazon.`Selling Partner`.APlusContent.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.Media.Reply.CreateHeaders, Amazon.`Selling Partner`.APlusContent.CreateMediaResponse>
            func get(
                mediaId: String,
                _ query: AmazonSellingPartnerAPlusContentContracts.API.Media.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.APlusContent.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.Media.Reply.GetHeaders, Amazon.`Selling Partner`.APlusContent.GetMediaResponse>
            func update(
                mediaId: String,
                _ query: AmazonSellingPartnerAPlusContentContracts.API.Media.Request.UpdateQuery,
                _ request: AmazonSellingPartnerAPlusContentContracts.API.Media.Request.Update
            ) async throws(Amazon.`Selling Partner`.APlusContent.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.Media.Reply.UpdateHeaders, Amazon.`Selling Partner`.APlusContent.UpdateMediaResponse>
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.Media: HTTP.Interface {}

extension AmazonSellingPartnerAPlusContentContracts.API.Media.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "aplus/2020-11-01/media"
        HTTP.Body.json(AmazonSellingPartnerAPlusContentContracts.API.Media.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerAPlusContentContracts.API.Media.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.APlusContent.CreateMediaResponse.Codec>
            >,
            Amazon.`Selling Partner`.APlusContent.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerAPlusContentContracts.API.Media.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.APlusContent.CreateMediaResponse.coder)
            ),
            or: Amazon.`Selling Partner`.APlusContent.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.Media.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "aplus/2020-11-01/media"
        \.mediaId
        HTTP.Query.form(AmazonSellingPartnerAPlusContentContracts.API.Media.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerAPlusContentContracts.API.Media.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.APlusContent.GetMediaResponse.Codec>
            >,
            Amazon.`Selling Partner`.APlusContent.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerAPlusContentContracts.API.Media.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.APlusContent.GetMediaResponse.coder)
            ),
            or: Amazon.`Selling Partner`.APlusContent.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.Media.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "aplus/2020-11-01/media"
        \.mediaId
        HTTP.Query.form(AmazonSellingPartnerAPlusContentContracts.API.Media.Request.UpdateQuery.self)
        HTTP.Body.json(AmazonSellingPartnerAPlusContentContracts.API.Media.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerAPlusContentContracts.API.Media.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.APlusContent.UpdateMediaResponse.Codec>
            >,
            Amazon.`Selling Partner`.APlusContent.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerAPlusContentContracts.API.Media.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.APlusContent.UpdateMediaResponse.coder)
            ),
            or: Amazon.`Selling Partner`.APlusContent.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.Media {
    public enum Request {}
}

extension AmazonSellingPartnerAPlusContentContracts.API.Media.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("mediaType")
        public var mediaType: AmazonSellingPartnerAPlusContentContracts.API.Media.Request.Create.MediaType
        @Named("uploadDestinationId")
        public var uploadDestinationId: String?
        @Named("mediaId")
        public var mediaId: String?
        public var title: String?
        public var descriptions: [Amazon.`Selling Partner`.APlusContent.Description]?
        @Named("relatedMedia")
        public var relatedMedia: [Amazon.`Selling Partner`.APlusContent.RelatedMediaInput]?

        public init(
            mediaType: AmazonSellingPartnerAPlusContentContracts.API.Media.Request.Create.MediaType,
            uploadDestinationId: String? = nil,
            mediaId: String? = nil,
            title: String? = nil,
            descriptions: [Amazon.`Selling Partner`.APlusContent.Description]? = nil,
            relatedMedia: [Amazon.`Selling Partner`.APlusContent.RelatedMediaInput]? = nil
        ) {
            self.mediaType = mediaType
            self.uploadDestinationId = uploadDestinationId
            self.mediaId = mediaId
            self.title = title
            self.descriptions = descriptions
            self.relatedMedia = relatedMedia
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.Media.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("associatedMediaId")
        public var associatedMediaId: String?

        public init(associatedMediaId: String? = nil) {
            self.associatedMediaId = associatedMediaId
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.Media.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("associatedMediaId")
        public var associatedMediaId: String?

        public init(associatedMediaId: String? = nil) {
            self.associatedMediaId = associatedMediaId
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.Media.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var descriptions: [Amazon.`Selling Partner`.APlusContent.Description]?

        public init(title: String? = nil, descriptions: [Amazon.`Selling Partner`.APlusContent.Description]? = nil) {
            self.title = title
            self.descriptions = descriptions
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.Media {
    public enum Reply {}
}

extension AmazonSellingPartnerAPlusContentContracts.API.Media.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.Media.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.Media.Reply {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.Media.Request.Create.MediaType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VIDEO": .video
            case "IMAGE": .image
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .video: "VIDEO"
        case .image: "IMAGE"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.Media.Request.Create {
    public enum MediaType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case video
        case image
        case other(String)
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.Media.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerAPlusContentContracts.API.Media.Reply.CreateHeaders {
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

extension AmazonSellingPartnerAPlusContentContracts.API.Media.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerAPlusContentContracts.API.Media.Reply.GetHeaders {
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

extension AmazonSellingPartnerAPlusContentContracts.API.Media.Reply.UpdateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerAPlusContentContracts.API.Media.Reply.UpdateHeaders {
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
