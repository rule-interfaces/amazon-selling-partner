public import Amazon_Selling_Partner_Services_Types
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

extension AmazonSellingPartnerServicesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Documents: Documents.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: AmazonSellingPartnerServicesContracts.API.Documents.Request.Create
            ) async throws(Amazon.`Selling Partner`.Services.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.Documents.Reply.CreateHeaders, Amazon.`Selling Partner`.Services.CreateServiceDocumentUploadDestination>
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.Documents: HTTP.Interface {}

extension AmazonSellingPartnerServicesContracts.API.Documents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "service/v1/documents"
        HTTP.Body.json(AmazonSellingPartnerServicesContracts.API.Documents.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerServicesContracts.API.Documents.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Services.CreateServiceDocumentUploadDestination.Codec>
            >,
            Amazon.`Selling Partner`.Services.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerServicesContracts.API.Documents.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Services.CreateServiceDocumentUploadDestination.coder)
            ),
            or: Amazon.`Selling Partner`.Services.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerServicesContracts.API.Documents {
    public enum Request {}
}

extension AmazonSellingPartnerServicesContracts.API.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("contentType")
        public var contentType: AmazonSellingPartnerServicesContracts.API.Documents.Request.Create.ContentType
        @Named("contentLength")
        public var contentLength: Int64
        @Named("contentMD5")
        public var contentMd5: String?

        public init(contentType: AmazonSellingPartnerServicesContracts.API.Documents.Request.Create.ContentType, contentLength: Int64, contentMd5: String? = nil) {
            self.contentType = contentType
            self.contentLength = contentLength
            self.contentMd5 = contentMd5
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.Documents {
    public enum Reply {}
}

extension AmazonSellingPartnerServicesContracts.API.Documents.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.Documents.Request.Create.ContentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TIFF": .tiff
            case "JPG": .jpg
            case "PNG": .png
            case "JPEG": .jpeg
            case "GIF": .gif
            case "PDF": .pdf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tiff: "TIFF"
        case .jpg: "JPG"
        case .png: "PNG"
        case .jpeg: "JPEG"
        case .gif: "GIF"
        case .pdf: "PDF"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.Documents.Request.Create {
    public enum ContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tiff
        case jpg
        case png
        case jpeg
        case gif
        case pdf
        case other(String)
    }
}

extension AmazonSellingPartnerServicesContracts.API.Documents.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerServicesContracts.API.Documents.Reply.CreateHeaders {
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
