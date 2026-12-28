import Amazon
import IETF_RFC_9110

extension Amazon.SellingPartner {
    static var limit: IETF.RFC.`9110`.Field.Name { .init(unchecked: "x-amzn-RateLimit-Limit") }

    static var request: IETF.RFC.`9110`.Field.Name { .init(unchecked: "x-amzn-RequestId") }
}
