# AI-Assisted Healthcare Analysis

## AI Integration

Tool: Claude Desktop
Integration: Microsoft Power BI Modeling MCP
Access Mode: Read-only

## Validation Results

- 6 reporting tables detected
- 6 DAX measures verified
- 27 breakdown rows cross-checked
- Appointment counts and rates matched
- No model modifications performed

## Advanced Finding: Simpson's Paradox

Overall no-show rates:

- SMS received: 27.57%
- No SMS received: 16.70%

However, within waiting-period groups where both
SMS categories exist, SMS recipients had lower
no-show rates.

Same-day appointments account for 38,562 records,
all belonging to the no-SMS group.

This creates an aggregate reversal and highlights
the importance of controlling for confounding factors.

## Business Recommendations

1. Pilot earlier appointment slots and reconfirmation
   for patients with longer waiting periods.
2. Evaluate SMS effectiveness through controlled testing.
3. Test age-appropriate outreach and easier rescheduling.

## Hypothetical Impact

Current no-show rate: 20.19%
Target no-show rate: 15.00%

Potential additional attended appointments: 5,736

This scenario assumes unchanged appointment volume.

## Limitations

- Observational data does not establish causation.
- Saturday had only 39 appointments.
- Aggregate validation does not guarantee source accuracy.
- Average waiting days could not be independently
  recalculated from grouped summaries.
- AI findings were reviewed against SQL results.