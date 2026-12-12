# Supporting Evidence

## Overview

Visual evidence supporting the manual API testing,
exploratory UI testing, defect reporting, and MCP
integration documented in this portfolio.

## Evidence Index

| Evidence | Related Test or Finding |
|---|---|
| [Successful API Response](./01-api-success-200.png) | TC-API-001 |
| [Input Validation Error](./02-api-validation-422.png) | TC-API-004 |
| [API Request Body](./03-api-request-body.png) | API Request Configuration |
| [Missing Data Classification](./04-ui-missing-data.png) | BUG-001 |
| [Missing Data Reproduction](./05-ui-missing-data-reproduction.png) | BUG-001 |
| [Ambiguous No-Data Message](./06-ui-no-data-message.png) | BUG-004 |
| [Heatmap Readability](./07-heatmap-readability.png) | TC-UI-002 |
| [Activity Processing](./08-activity-processing.png) | Dashboard Activity Tracking |
| [Activity Completion](./09-activity-completed.png) | Dashboard Activity Tracking |
| [MCP Connection Error](./10-mcp-disconnected.png) | BUG-005 |

---

## 1. REST API Testing

### Successful API Request — HTTP 200

![Successful API Request](./01-api-success-200.png)

### Negative Testing — HTTP 422

![Input Validation Error](./02-api-validation-422.png)

### Request Body Configuration

![JSON Request Body](./03-api-request-body.png)

---

## 2. Exploratory UI Testing

### Missing Data Classification

![Missing Data](./04-ui-missing-data.png)

### Reproduction at a Different Location

![Missing Data Reproduction](./05-ui-missing-data-reproduction.png)

### Ambiguous No-Data Message

![No Data Message](./06-ui-no-data-message.png)

### Heatmap Readability

![Heatmap Readability](./07-heatmap-readability.png)

---

## 3. Asynchronous Activity Tracking

### Processing State

![Activity Processing](./08-activity-processing.png)

### Completed State

![Activity Completed](./09-activity-completed.png)

---

## 4. MCP Integration Troubleshooting

### Initial Connection Failure

![MCP Connection Error](./10-mcp-disconnected.png)

The connection was subsequently established after
configuration troubleshooting.

The screenshot documents the initial failure,
not the successful connection.

---

## Related Documentation

- [Test Cases](../Test-Cases)
- [Bug Reports](../Bug-Reports)
- [API Design Review](../API-Design-Review)
- [Documentation Review](../Documentation-Review)
- [AI Integration](../AI-Integration)

## Confidentiality

Sensitive credentials and private identifiers are excluded.
Screenshots are cropped or redacted where necessary.

## Evidence Limitations

Screenshots represent individual observations during
manual testing and do not establish comprehensive
test coverage or confirmed root causes.

