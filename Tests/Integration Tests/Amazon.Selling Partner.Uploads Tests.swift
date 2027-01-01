import Amazon_Selling_Partner_Uploads
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.Uploads Tests` {}

extension `Amazon.Selling Partner.Uploads Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("uploads-api-model/uploads_2020-11-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/uploads/2020-11-01/uploadDestinations/{resource}"]["post"]["responses"]["201"],
                at: "POST /uploads/2020-11-01/uploadDestinations/{resource} 201"
            ),
            as: Amazon.`Selling Partner`.Uploads.CreateUploadDestinationResponse.self
        )
        #expect(count == 1)
    }
}
