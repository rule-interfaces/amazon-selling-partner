import Amazon_Selling_Partner_Services
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.Services Tests` {}

extension `Amazon.Selling Partner.Services Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("services-api-model/services")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/service/v1/serviceJobs/{serviceJobId}/appointments/{appointmentId}/resources"]["put"]["responses"]["200"],
                at: "PUT /service/v1/serviceJobs/{serviceJobId}/appointments/{appointmentId}/resources 200"
            ),
            as: Amazon.`Selling Partner`.Services.AssignAppointmentResourcesResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/service/v1/serviceJobs/{serviceJobId}/appointments/{appointmentId}/resources"]["put"]["responses"]["200"],
                at: "PUT /service/v1/serviceJobs/{serviceJobId}/appointments/{appointmentId}/resources 200"
            ),
            as: AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Resources.Request.Assign.self
        )
        count += Example.holds(
            Example.requests(
                paths["/service/v1/serviceJobs/{serviceJobId}/appointments/{appointmentId}/fulfillment"]["put"]["responses"]["204"],
                at: "PUT /service/v1/serviceJobs/{serviceJobId}/appointments/{appointmentId}/fulfillment 204"
            ),
            as: AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Fulfillment.Request.Set.self
        )
        count += Example.holds(
            Example.replies(
                paths["/service/v1/serviceJobs/{serviceJobId}/appointments"]["post"]["responses"]["200"],
                at: "POST /service/v1/serviceJobs/{serviceJobId}/appointments 200"
            ),
            as: Amazon.`Selling Partner`.Services.SetAppointmentResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/service/v1/serviceJobs/{serviceJobId}/appointments"]["post"]["responses"]["200"],
                at: "POST /service/v1/serviceJobs/{serviceJobId}/appointments 200"
            ),
            as: AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Request.Add.self
        )
        count += Example.holds(
            Example.replies(
                paths["/service/v1/serviceJobs/{serviceJobId}/appointments/{appointmentId}"]["post"]["responses"]["200"],
                at: "POST /service/v1/serviceJobs/{serviceJobId}/appointments/{appointmentId} 200"
            ),
            as: Amazon.`Selling Partner`.Services.SetAppointmentResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/service/v1/serviceJobs/{serviceJobId}/appointments/{appointmentId}"]["post"]["responses"]["200"],
                at: "POST /service/v1/serviceJobs/{serviceJobId}/appointments/{appointmentId} 200"
            ),
            as: AmazonSellingPartnerServicesContracts.API.ServiceJobs.Appointments.Request.Reschedule.self
        )
        count += Example.holds(
            Example.replies(
                paths["/service/v1/serviceJobs/{serviceJobId}/appointmentSlots"]["get"]["responses"]["200"],
                at: "GET /service/v1/serviceJobs/{serviceJobId}/appointmentSlots 200"
            ),
            as: Amazon.`Selling Partner`.Services.GetAppointmentSlotsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/service/v1/serviceJobs/{serviceJobId}"]["get"]["responses"]["200"],
                at: "GET /service/v1/serviceJobs/{serviceJobId} 200"
            ),
            as: Amazon.`Selling Partner`.Services.GetServiceJobByServiceJobIdResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/service/v1/serviceJobs"]["get"]["responses"]["200"],
                at: "GET /service/v1/serviceJobs 200"
            ),
            as: Amazon.`Selling Partner`.Services.GetServiceJobsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/service/v1/serviceResources/{resourceId}/capacity/range"]["post"]["responses"]["200"],
                at: "POST /service/v1/serviceResources/{resourceId}/capacity/range 200"
            ),
            as: Amazon.`Selling Partner`.Services.RangeSlotCapacity.self
        )
        count += Example.holds(
            Example.requests(
                paths["/service/v1/serviceResources/{resourceId}/capacity/range"]["post"]["responses"]["200"],
                at: "POST /service/v1/serviceResources/{resourceId}/capacity/range 200"
            ),
            as: AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range.Request.Get.self
        )
        count += Example.holds(
            Example.replies(
                paths["/service/v1/serviceResources/{resourceId}/capacity/fixed"]["post"]["responses"]["200"],
                at: "POST /service/v1/serviceResources/{resourceId}/capacity/fixed 200"
            ),
            as: Amazon.`Selling Partner`.Services.FixedSlotCapacity.self
        )
        count += Example.holds(
            Example.requests(
                paths["/service/v1/serviceResources/{resourceId}/capacity/fixed"]["post"]["responses"]["200"],
                at: "POST /service/v1/serviceResources/{resourceId}/capacity/fixed 200"
            ),
            as: AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Fixed.Request.Get.self
        )
        count += Example.holds(
            Example.replies(
                paths["/service/v1/serviceResources/{resourceId}/schedules"]["put"]["responses"]["200"],
                at: "PUT /service/v1/serviceResources/{resourceId}/schedules 200"
            ),
            as: Amazon.`Selling Partner`.Services.UpdateScheduleResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/service/v1/serviceResources/{resourceId}/schedules"]["put"]["responses"]["200"],
                at: "PUT /service/v1/serviceResources/{resourceId}/schedules 200"
            ),
            as: AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules.Request.Update.self
        )
        count += Example.holds(
            Example.replies(
                paths["/service/v1/reservation"]["post"]["responses"]["200"],
                at: "POST /service/v1/reservation 200"
            ),
            as: Amazon.`Selling Partner`.Services.CreateReservationResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/service/v1/reservation"]["post"]["responses"]["200"],
                at: "POST /service/v1/reservation 200"
            ),
            as: AmazonSellingPartnerServicesContracts.API.Reservation.Request.Create.self
        )
        count += Example.holds(
            Example.replies(
                paths["/service/v1/reservation/{reservationId}"]["put"]["responses"]["200"],
                at: "PUT /service/v1/reservation/{reservationId} 200"
            ),
            as: Amazon.`Selling Partner`.Services.UpdateReservationResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/service/v1/reservation/{reservationId}"]["put"]["responses"]["200"],
                at: "PUT /service/v1/reservation/{reservationId} 200"
            ),
            as: AmazonSellingPartnerServicesContracts.API.Reservation.Request.Update.self
        )
        count += Example.holds(
            Example.replies(
                paths["/service/v1/appointmentSlots"]["get"]["responses"]["200"],
                at: "GET /service/v1/appointmentSlots 200"
            ),
            as: Amazon.`Selling Partner`.Services.GetAppointmentSlotsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/service/v1/documents"]["post"]["responses"]["200"],
                at: "POST /service/v1/documents 200"
            ),
            as: Amazon.`Selling Partner`.Services.CreateServiceDocumentUploadDestination.self
        )
        count += Example.holds(
            Example.requests(
                paths["/service/v1/documents"]["post"]["responses"]["200"],
                at: "POST /service/v1/documents 200"
            ),
            as: AmazonSellingPartnerServicesContracts.API.Documents.Request.Create.self
        )
        #expect(count == 53)
    }
}
