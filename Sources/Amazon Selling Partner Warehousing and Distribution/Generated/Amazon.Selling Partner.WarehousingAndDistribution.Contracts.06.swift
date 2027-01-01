public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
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

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InboundEligibility: InboundEligibility.Interface, Sendable {
        public protocol Interface {
            func check(
                _ request: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundEligibility.Request.Check
            ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundEligibility.Reply.CheckHeaders,
                    Amazon.`Selling Partner`.WarehousingAndDistribution.InboundEligibility
                >
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundEligibility: HTTP.Interface {}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundEligibility.Check: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "awd/2024-05-09/inboundEligibility"
        HTTP.Body.json(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundEligibility.Request.Check.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundEligibility.Reply.CheckHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.WarehousingAndDistribution.InboundEligibility.Codec>
            >,
            Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundEligibility.Reply.CheckHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.WarehousingAndDistribution.InboundEligibility.coder)
            ),
            or: Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundEligibility {
    public enum Request {}
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundEligibility.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Check: Hashable, Sendable, JSON.Coded {
        @Named("packagesToInbound")
        public var packagesToInbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]

        public init(packagesToInbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]) {
            self.packagesToInbound = packagesToInbound
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundEligibility {
    public enum Reply {}
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundEligibility.Reply {
    public struct CheckHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundEligibility.Reply.CheckHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundEligibility.Reply.CheckHeaders {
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
