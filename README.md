# CRM & Incident Analysis (SQL)

## Project Overview
This project analyzes customer support incidents using a simplified CRM database.  
The objective is to evaluate incident volume, severity, resolution performance, and customer impact using SQL queries in MySQL.

The project demonstrates how relational databases and SQL can be used to extract operational insights and support data-driven decision-making.


## Objectives
- Analyze overall incident volume and severity
- Identify critical and unresolved incidents
- Evaluate support performance through resolution time
- Assess customer impact and identify potential risk areas
- Detect recurring issue patterns


## Dataset
The dataset represents a simplified CRM system and includes:
- Customer information
- Support tickets with issue type, priority, status, and dates

The data was structured into two relational tables:
- `customers`
- `tickets`


## Methodology
- Designed a relational database schema in MySQL
- Linked tables using a foreign key (`customer_id`)
- Executed SQL queries using:
  - JOINs
  - Aggregation functions (`COUNT`, `AVG`)
  - Conditional filtering (`WHERE`)
  - Date calculations (`DATEDIFF`)
- Interpreted results from a business perspective


## Key Findings
- 65% of tickets were resolved, while 35% remain open
- One critical ticket is still unresolved and affects a specific customer
- Average resolution time is approximately 1.3 days
- Bug and Performance issues are the most frequent incident types
- All critical incidents are related to Bug issues
- Some customers generate more incidents and open tickets than others, indicating higher operational risk


## Conclusion
The analysis shows that support performance is generally efficient, but risks remain concentrated around bug-related incidents and specific customers with unresolved tickets.  
Prioritizing critical issues and monitoring recurring problems can help improve service quality and operational stability.


## Limitations
- The dataset represents a simplified version of a CRM system
- The analysis is descriptive and exploratory rather than predictive
- Results should be interpreted as illustrative rather than exhaustive


