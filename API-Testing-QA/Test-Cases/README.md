# Manual Test Cases

## Test Environment

- Testing Type: Manual Testing
- API Testing Tool: Postman
- Platform: Web Application
- AI Integration: Claude MCP
- Assessment Date: November 2026

## Test Execution Summary

| Test ID | Test Scenario | Status |
|---|---|---|
| TC-API-001 | Valid API request submission | PASS |
| TC-API-002 | Asynchronous result retrieval | PASS |
| TC-API-003 | Environmental parameter selection | Potential Issue |
| TC-API-004 | Invalid latitude validation | PASS |
| TC-UI-001 | Missing data representation | Issue Observed |
| TC-UI-002 | Heatmap readability | Usability Issue |
| TC-UI-003 | Additional information access | Issue Observed |
| TC-MCP-001 | MCP connector configuration | PASS after retry |
| TC-MCP-002 | Environmental data retrieval | PASS |
| TC-MCP-003 | Asynchronous heatmap generation | PASS |
| TC-MCP-004 | AI-generated output accuracy | Issue Observed |

---

## TC-API-001 — Valid API Request Submission

| Field | Details |
|---|---|
| Test Type | Positive Functional Testing |
| Method | POST |
| Endpoint | /v1/env_params |
| Preconditions | Valid API credentials |
| Expected Result | Successful submission and activity ID |
| Actual Result | HTTP 200 OK with activity ID |
| Response Time | 1.01 seconds |
| Status | PASS |

### Test Steps

1. Configure the POST request in Postman.
2. Add authentication and content-type headers.
3. Enter valid coordinates and environmental parameters.
4. Submit the request.
5. Verify the response status and activity ID.

---

## TC-API-002 — Asynchronous Result Retrieval

| Field | Details |
|---|---|
| Test Type | Functional Testing |
| Method | GET |
| Endpoint | /v1/status/{activity_id} |
| Preconditions | Successfully submitted activity |
| Expected Result | Completed activity with result data |
| Actual Result | Completed status and environmental results |
| Status | PASS |

### Test Steps

1. Retrieve the activity ID from the POST response.
2. Configure the GET status request.
3. Submit the request.
4. Inspect the activity status and returned JSON.

---

## TC-API-003 — Environmental Parameter Selection

| Field | Details |
|---|---|
| Test Type | API Contract Testing |
| Input | Three selected environmental parameters |
| Expected Result | Selected measurements returned, or additional fields explicitly documented |
| Actual Result | Requested measurements and additional unselected measurements |
| Status | Potential Contract Issue |

### Observations

The response contained the requested measurements alongside
additional environmental fields.

Further testing and clarification of the intended API contract
are required before confirming an implementation defect.

---

## TC-API-004 — Invalid Latitude Validation

| Field | Details |
|---|---|
| Test Type | Negative Testing |
| Method | POST |
| Input | Latitude = 100 |
| Expected Result | Invalid latitude rejected |
| Actual Result | HTTP 422 with field-specific validation error |
| Response Time | 411 milliseconds |
| Status | PASS |

### Test Steps

1. Prepare a valid environmental request.
2. Change the latitude to 100.
3. Submit the request.
4. Verify the HTTP status code.
5. Inspect the validation message.

### Result

The API correctly rejected the invalid input and returned
a structured error identifying the latitude constraint.

---

## TC-UI-001 — Missing Data Representation

| Field | Details |
|---|---|
| Test Type | Exploratory UI Testing |
| Expected Result | Missing measurements clearly identified |
| Actual Result | Null values displayed with Low and Good classifications |
| Status | Issue Observed |

The same presentation was captured at two different locations.

---

## TC-UI-002 — Heatmap Readability

| Field | Details |
|---|---|
| Test Type | Usability Testing |
| Expected Result | Geographic context remains readable |
| Actual Result | Heatmap overlay obscures geographic labels |
| Status | Usability Issue |

---

## TC-UI-003 — Additional Information Access

| Field | Details |
|---|---|
| Test Type | Functional UI Testing |
| Expected Result | Additional information displayed |
| Actual Result | Page refresh reported instead of displaying details |
| Status | Issue Observed |

Controlled reproduction is required to establish the root cause.

---

## TC-MCP-001 — MCP Connector Configuration

| Field | Details |
|---|---|
| Test Type | Integration Testing |
| Expected Result | Authenticated MCP connection |
| Actual Result | Initial connection failure followed by successful setup |
| Status | PASS after retry |

---

## TC-MCP-002 — Environmental Data Retrieval

| Field | Details |
|---|---|
| Test Type | AI Integration Testing |
| Expected Result | Requested environmental data returned |
| Actual Result | Environmental measurements returned through Claude |
| Status | PASS at conversation-output level |

---

## TC-MCP-003 — Asynchronous Heatmap Generation

| Field | Details |
|---|---|
| Test Type | Integration and Workflow Testing |
| Expected Result | Activity submission and completed result retrieval |
| Actual Result | Processing followed by completed heatmap statistics |
| Status | PASS |

---

## TC-MCP-004 — AI Output Accuracy

| Field | Details |
|---|---|
| Test Type | AI Output Validation |
| Expected Result | Accurate interpretation of tool results |
| Actual Result | Incorrect grid-size estimate in the AI explanation |
| Status | Issue Observed and Subsequently Corrected |

The original tool output was reviewed to distinguish
AI interpretation errors from underlying API behavior.

---

## Testing Limitations

- All tests were performed manually.
- Automated regression testing was not performed.
- Load and concurrency testing were not performed.
- Potential defects require further controlled reproduction.
- Response times represent individual observations,
  not performance benchmarks.

