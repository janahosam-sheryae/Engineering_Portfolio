# Bug Reports & Defect Analysis

## Overview

This section documents issues identified during a practical
technical assessment involving REST APIs, a web dashboard,
and AI integration.

Findings are classified according to their observed behavior,
potential impact, reproducibility, and supporting evidence.

## Defect Summary

| Bug ID | Title | Severity | Priority | Status |
|---|---|---|---|---|
| BUG-001 | Missing values displayed with misleading classifications | Medium | P2 | Observed at two locations |
| BUG-002 | API returns unselected environmental parameters | Low | P2 | Requires clarification |
| BUG-003 | Additional information action refreshes the page | Medium | P2 | Reported issue |
| BUG-004 | Ambiguous no-data message | Low | P3 | Observed |
| BUG-005 | Insufficient MCP connection diagnostics | Low | P2 | Recovered after retry |

---

## BUG-001 — Missing Values Displayed with Misleading Classifications

### Environment

- Platform: Web Dashboard
- Component: Heatmap Information Panel
- Testing Type: Exploratory UI Testing

### Description

Unavailable environmental measurements are displayed
alongside classifications that may suggest favorable
environmental conditions.

### Steps to Reproduce

1. Open a generated heatmap.
2. Select a geographic point with unavailable measurements.
3. Open the Information panel.
4. Inspect the UV Index and Air Quality fields.

### Expected Behavior

Unavailable measurements should be clearly identified as
unavailable. If classifications are independently calculated,
their source should be explained.

### Actual Behavior

- UV Index: null (Low)
- Air Quality: null (Good)

### Impact

Users may incorrectly interpret missing measurements as
evidence of low UV exposure or good air quality.

### Classification

- Severity: Medium
- Priority: P2
- Reproducibility: Observed at two geographic locations.
- Status: UI presentation issue observed.

### Recommendation

Display unavailable measurements as N/A and avoid
unsupported classifications.

---

## BUG-002 — API Returns Unselected Environmental Parameters

### Environment

- Tool: Postman
- Component: Environmental Parameters API
- Method: POST and GET
- Testing Type: API Contract Testing

### Description

An API request specifying three environmental parameters
returned additional measurements beyond the requested fields.

### Steps to Reproduce

1. Configure a valid environmental API request.
2. Select the following analysis parameters:

   - relative_humidity_percent
   - apparent_temperature_celsius
   - wet_bulb_temperature_celsius

3. Submit the POST request.
4. Retrieve the returned activity ID.
5. Retrieve the completed result using the status endpoint.
6. Compare the requested and returned measurement fields.

### Expected Behavior

The response should contain the selected measurements,
or the API documentation should explicitly explain why
additional measurements are returned.

### Actual Behavior

The response contained the three requested measurements
alongside additional weather, air-quality, gas, and
solar measurements.

### Impact

Unexpected response fields may complicate client-side
data processing and response-contract expectations.

### Classification

- Severity: Low
- Priority: P2
- Reproducibility: One recorded request-response pair.
- Status: Potential API contract discrepancy.

### Recommendation

Clarify whether the analysis parameter controls computation,
response filtering, or subscription-specific behavior.

Further testing is required before confirming a defect.

---

## BUG-003 — Additional Information Action Refreshes the Page

### Environment

- Platform: Web Dashboard
- Component: Heatmap Information
- Testing Type: Functional UI Testing

### Description

The additional information action reportedly refreshed
the dashboard instead of displaying environmental details.

### Steps to Reproduce

1. Open a generated heatmap.
2. Select a geographic point.
3. Click More info.
4. Observe the resulting dashboard behavior.

### Expected Behavior

Additional environmental information should be displayed
without losing the current map context.

### Actual Behavior

The page reportedly refreshed and the requested
information did not appear.

### Impact

The behavior interrupted the user's workflow and prevented
access to additional environmental information.

### Classification

- Severity: Medium
- Priority: P2
- Reproducibility: Repeated within one reported session.
- Status: Requires controlled reproduction.

### Recommendation

Investigate navigation behavior, session state,
network requests, and error handling.

No screen recording or network trace was captured.

---

## BUG-004 — Ambiguous No-Data Message

### Environment

- Platform: Web Dashboard
- Component: Information Panel
- Testing Type: Exploratory UI Testing

### Description

A generic no-data message appears while temperature
information remains available.

### Steps to Reproduce

1. Open a generated heatmap.
2. Select a point with available temperature information
   but unavailable additional measurements.
3. Inspect the Information panel.

### Expected Behavior

The interface should identify which specific measurements
are unavailable.

### Actual Behavior

A valid temperature value was displayed alongside
the message:

"No data is currently available"

### Impact

Users may misunderstand which data is missing.

### Classification

- Severity: Low
- Priority: P3
- Status: UI wording ambiguity observed.

### Recommendation

Replace the generic message with a more specific message,
such as:

"Additional environmental data is currently unavailable."

---

## BUG-005 — Insufficient MCP Connection Diagnostics

### Environment

- Client: Claude Web
- Integration: Remote MCP Connector
- Testing Type: Integration Testing

### Description

An initial connector setup attempt failed with a generic
connectivity message that provided limited diagnostic detail.

### Steps to Reproduce

1. Configure a custom remote MCP connector.
2. Attempt to establish the connection.
3. Inspect the connection status and error message.

### Expected Behavior

The connector should establish a connection when correctly
configured or provide actionable troubleshooting information.

### Actual Behavior

The connector initially displayed a disconnected state
and a generic reachability error.

Connection succeeded after configuration troubleshooting.

### Impact

Limited diagnostic information can make it difficult
to distinguish authentication, configuration, and
server availability problems.

### Classification

- Severity: Low
- Priority: P2
- Status: Recovered after retry.
- Root Cause: Not established.

### Recommendation

Provide clearer diagnostic messages for authentication,
configuration, and connectivity failures.

---

## Reporting Principles

- Distinguish observed issues from confirmed defects.
- Document expected and actual behavior.
- Record reproduction limitations.
- Avoid unsupported root-cause assumptions.
- Separate feature recommendations from defects.
- Protect credentials and sensitive information.

All severity and priority classifications are proposed
for triage purposes and are not vendor-confirmed.

