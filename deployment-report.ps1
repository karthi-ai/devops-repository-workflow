
# Deployment Report Automation

# Step 1: Locate input CSV
$scriptDirectory = $PSScriptRoot
$dataPath = Join-Path $scriptDirectory "data\working\practice-data.csv"

# Step 2: Validate file existence
if (-not (Test-Path $dataPath)) {
    Write-Error "Input CSV file not found: $dataPath"
    exit 1
}

# Step 3: Import CSV
$data = Import-Csv $dataPath

# Step 4: Validate empty input
if ($null -eq $data -or $data.Count -eq 0) {
    Write-Error "Input CSV is empty or contains no records."
    exit 1
}

# Step 5: Validate required columns
$requiredColumns = @(
    "run_id",
    "stage",
    "status",
    "duration_seconds",
    "version"
)

$actualColumns = $data[0].PSObject.Properties.Name

foreach ($column in $requiredColumns) {
    if ($column -notin $actualColumns) {
        Write-Error "Required column missing: $column"
        exit 1
    }
}

# Step 6: Validate duration values
foreach ($row in $data) {
    $duration = 0

    if ([string]::IsNullOrWhiteSpace($row.duration_seconds) -or
        -not [int]::TryParse($row.duration_seconds, [ref]$duration) -or
        $duration -lt 0) {

        Write-Error "Invalid duration_seconds for run_id: $($row.run_id)"
        exit 1
    }
}

# Step 7: Generate deployment report
$totalJobs = $data.Count

$pendingJobs = ($data | Where-Object {
    $_.status -eq "pending"
}).Count

$slowJobs = $data | Where-Object {
    [int]$_.duration_seconds -gt 60
}

$durations = $data | ForEach-Object {
    [int]$_.duration_seconds
}

$averageDuration = ($durations | Measure-Object -Average).Average

# Step 8: Create summary report
$report = @"
===== DEPLOYMENT REPORT =====
Total Jobs: $totalJobs
Pending Jobs: $pendingJobs
Slow Jobs: $($slowJobs.Count)
Average Duration: $averageDuration seconds
"@

Write-Host $report

$report | Out-File (Join-Path $scriptDirectory "deployment-summary.txt")

$slowJobs | Export-Csv (Join-Path $scriptDirectory "slow-jobs-report.csv") -NoTypeInformation

Write-Host "`nReports saved successfully!"
