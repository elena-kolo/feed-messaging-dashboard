# Feed & Messaging: Cross-Service Activity Dashboard

A Superset dashboard that shows how people use two services of one product, a content feed and a messaging service, and how much their audiences overlap. The analysis uses simulated product data.

![Dashboard overview](screenshots/feed_messaging_dashboard_overview.png)

## Business Context

The dashboard gives product teams one view of how people use two services: a content feed and a messaging service. It tracks daily activity, shows who the users are and where they come from, and checks how much the two audiences overlap.

It answers four questions. Each one has its own section in Key Findings.

1. How large is the daily audience, and how do the services overlap?
2. How did the audience change over time?
3. Who are the users, and do the two services differ?
4. Where do the users come from?

## Key Findings

### How large is the daily audience, and how do the services overlap?

On 2026-11-28, the last day in the data, the platform had 20,717 daily active users. Feed DAU (18,729) and Messaging DAU (2,251) overlap, so they do not add up to Total DAU. The shares below are calculated from Total DAU. The segments do not overlap, so they add up to 100%.

| Segment | Share of Total DAU | Users |
|---|---:|---:|
| Feed only | 89.1% | 18,466 |
| Messaging only | 9.6% | 1,988 |
| Both services | 1.3% | 263 |
| Total DAU | 100% | 20,717 |

### How did the audience change over time?

Activity data starts on 2026-09-05. Comparing two days shown on the dashboard, 2026-09-15 and 2026-11-28:

| Metric | 2026-09-15 | 2026-11-28 | Change, users | Change, % |
|---|---:|---:|---:|---:|
| Total DAU | 8,162 | 20,717 | +12,555 | +153.8% |
| Feed DAU | 7,773 | 18,729 | +10,956 | +140.9% |
| Messaging DAU | 594 | 2,251 | +1,657 | +279.0% |
| Both services | 205 | 263 | +58 | +28.3% |

The increase in Total DAU can be split into the three non-overlapping segments:

| Segment | 2026-09-15 | 2026-11-28 | Change, users | Share of total growth |
|---|---:|---:|---:|---:|
| Feed only | 7,568 | 18,466 | +10,898 | 86.8% |
| Messaging only | 389 | 1,988 | +1,599 | 12.7% |
| Both services | 205 | 263 | +58 | 0.5% |
| Total DAU | 8,162 | 20,717 | +12,555 | 100% |

Feed drives most of the audience growth: it accounts for 86.8% of the increase in Total DAU. Messaging grows faster in relative terms (+279.0% vs +140.9%) but from a much smaller base. Users active in both services on the same day add only 0.5% of the growth, so the two services are used mostly by different people. 

On 2026-10-24, Total DAU drops to 15,487 from 18,361 the day before (-15.7%) and recovers to 18,805 the next day. This README does not analyze the cause.

### Who are the users, and do the two services differ?

The demographic charts count unique users over the last quarter. Shares are calculated within each service, and a user active in both services appears in both columns.

**Age group**

| Age group | Feed | Messaging |
|---|---:|---:|
| 0–17* | 13.4% | 13.5% |
| 18–24 | 38.7% | 38.7% |
| 25–34 | 25.7% | 25.6% |
| 35–44 | 14.7% | 14.7% |
| 45–54 | 5.8% | 5.9% |
| 55+ | 1.7% | 1.6% |

_*The minimum observed age is 14, so the 0–17 group starts at 14._

**Gender**

| Gender | Feed | Messaging |
|---|---:|---:|
| Female | 55.2% | 55.4% |
| Male | 44.8% | 44.6% |

**Operating system**

| OS | Feed | Messaging |
|---|---:|---:|
| Android | 65.0% | 64.9% |
| iOS | 35.0% | 35.1% |

The audience is young. About two thirds of users (64%) are 18–34 years old, and almost 78% are under 35, in both services. Women are slightly more than half of users (55%). Android accounts for about two thirds of users (65%) and iOS for about one third (35%). The two audiences look almost the same: age, gender and OS shares differ by at most 0.2 percentage points between Feed and Messaging.

### Where do the users come from?

Shares are calculated from all unique users over the last quarter.

| Country | Share of users | Users |
|---|---:|---:|
| Russia | 87.6% | 127k |
| Ukraine | 5.1% | 7.37k |
| Belarus | 2.0% | 2.95k |
| Kazakhstan | 2.0% | 2.84k |

Country shares are almost identical in the two services. The audience is concentrated in one country, and 87.6% of users are in Russia. Among cities, Moscow has 19.3k users (13.3%) and Saint Petersburg has 6.1k (4.2%). Moscow is the largest city by a wide margin.

## Next Steps

Investigate the drop on 2026-10-24 in a separate dashboard.

## Data and Dashboard Design

The data comes from two event tables:

- `feed_actions`: feed events (views and likes).
- `message_actions`: message events.

Both tables contain user attributes (age, gender, country, city, OS). Activity data starts on 2026-09-05.

**Definitions**

- **DAU.** Unique users with at least one event on a given day.
- **Total DAU.** Unique users active in at least one of the two services.
- **Both services.** Users active in both services on the same day.
- **Demographics and geo.** Unique users over the last quarter, not daily values.

**Dashboard structure**

| Section | Charts |
|---|---|
| Header | Total DAU. |
| 1. Daily Active Users by Service | Feed DAU, Messaging DAU, Both Services DAU. |
| 2. Service Usage & Activity | DAU by service, activity by action type, DAU by service usage, daily audience composition. |
| 3. Audience Demographics | Age, gender and OS, each overall and by service. |
| 4. Geo | Countries and cities, overall and by service. |

The tiles show the last day in the data. All charts use the relative range Last quarter. The OS and Country filters are not set.

## Limitations

**What the data cannot show**

- Descriptive only. The dashboard shows what happened, not why. It has no statistical tests and does not explain causes, including the drop on 2026-10-24.
- Same-day overlap. A person who uses Feed on one day and Messaging on another is not counted as using both.

**Data handling**

- Attribute values. Age, gender, country, city and OS are taken as the last value per user, day and service. A user whose attribute changed can appear in more than one category, so category totals can exceed the number of unique users.
- Start of the data. DAU grows from a very small base in September because activity data starts on 2026-09-05. 
- Day-to-day variation. Messaging DAU fluctuates a lot, so comparisons between two single days are rough.
- Date range in SQL. Dates in the SQL files are a snapshot at export time. The charts in Superset use a relative range, Last quarter.

## Project Materials

| Material | Description |
|---|---|
| [Dashboard screenshot](screenshots/feed_messaging_dashboard_overview.png) | Full dashboard, as exported from Superset |
| [SQL queries](sql/) | One query per chart, 18 files |

## Tools

- Apache Superset for the dashboard.
- SQL (ClickHouse) for chart queries.

## Data Access and Reproducibility

The raw data is not included in this repository. Each file in `sql/` is the query behind one chart and starts with two comment lines: what it calculates and which chart it feeds.

```text
feed-messaging-dashboard/
├── README.md
├── screenshots/
│   └── feed_messaging_dashboard_overview.png
└── sql/
    └── 18 chart queries
```