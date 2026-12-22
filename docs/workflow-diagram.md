\# CI/CD Workflow Diagram



This project uses GitHub Actions to validate and generate reports from the supplied practice dataset.



```mermaid

flowchart TD

&#x20;   A\[Push to main or feature branch / Pull Request] --> B\[GitHub Actions starts]

&#x20;   B --> C\[Checkout repository]

&#x20;   C --> D\[Run PowerShell report script]

&#x20;   D --> E\[Validate input CSV]

&#x20;   E --> F\[Verify normal input output]

&#x20;   F --> G\[Test missing CSV handling]

&#x20;   G --> H\[Test invalid duration handling]

&#x20;   H --> I\[Upload deployment reports]

&#x20;   I --> J\[Workflow completed successfully]



&#x20;   E -->|Invalid input| K\[Report validation error]

&#x20;   F -->|Unexpected output| L\[Fail workflow]

&#x20;   G -->|Unexpected result| L

&#x20;   H -->|Unexpected result| L

```

