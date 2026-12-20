
# Deployment Report Automation

$data = Import-Csv "$HOME\Downloads\practice-data.csv"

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

# Create summary report
$report = @"
===== DEPLOYMENT REPORT =====
Total Jobs: $totalJobs
Pending Jobs: $pendingJobs
Slow Jobs: $($slowJobs.Count)
Average Duration: $averageDuration seconds
"@

# Display report
Write-Host $report

# Save summary to a text file
$report | Out-File ".\deployment-summary.txt"

# Save slow jobs to a CSV file
$slowJobs | Export-Csv ".\slow-jobs-report.csv" -NoTypeInformation

Write-Host "`nReports saved successfully!"
