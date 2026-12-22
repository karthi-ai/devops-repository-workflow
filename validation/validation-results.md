\# Validation Results



\## Project: Simulated Delivery Pipeline



\### Test 1: Normal Input



\- Input: Supplied practice-data.csv

\- Expected result: Script generates deployment reports successfully.

\- Observed result: Passed.

\- Evidence: GitHub Actions successful workflow run.



\### Test 2: Missing Input File



\- Input: CSV file temporarily removed from the test environment.

\- Expected result: Script rejects the missing input file.

\- Observed result: Passed.

\- Evidence: GitHub Actions log displays "Missing input test passed!"



\### Test 3: Invalid Duration



\- Input: First record's duration\_seconds changed to "invalid".

\- Expected result: Script rejects the invalid duration.

\- Observed result: Passed.

\- Evidence: GitHub Actions log displays "Invalid duration test passed!"



\## Summary



All three validation scenarios passed in the successful GitHub Actions workflow run.



The negative test cases were executed against temporary test copies. The original supplied dataset was preserved.

