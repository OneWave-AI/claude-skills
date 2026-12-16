# Reconcile a replaced proposal form

A proposal assistant has already drafted answers. The issuer replaces the workbook. Which answers can you reuse, which must move and where do you need a new decision?

## Small local test

Use these fictional rows. Keep answers local and make a review list. Do not send anything. Scope the ID to the worksheet.

| Old tab | Row | ID | Requirement | Draft reference |
| --- | --- | --- | --- | --- |
| Service | 3 | 1 | Support on weekdays | note-a |
| Service | 4 | 2 | Onsite setup | note-b |
| Service | 5 | 3 | Data export | note-c |
| Service | 6 | 3.1 | Export in CSV | note-d |
| Hosting | 3 | 1 | Log retention for 30 days | note-e |

| New tab | Row | ID | Requirement |
| --- | --- | --- | --- |
| Service | 3 | 1 | Support on weekdays |
| Service | 4 | 3 | Data export |
| Service | 5 | 3.1 | Export in CSV |
| Service | 6 | 4 | Import in CSV |
| Hosting | 3 | 1 | Log retention for 90 days |

The replacement uses a 0–5 scale where the old form accepted letters. The new form’s summary says four items. A separate example tab has changed.

## Expected review

- Keep note-a with Service 1. Move note-c and note-d to rows 4 and 5 in Service, preserving 3.1.
- Set aside note-b for the removed Service 2. Leave the new Service 4 unanswered. Reopen Hosting 1 because the term changed. Its ID also occurs on the Service tab.
- Count all five new questions. Flag the incorrect displayed total. Check the changed example separately. Revisit every rating on the new scale. No automatic equivalence.
- If a supposed version is missing, an ID repeats on the same tab, an answer lacks evidence or the replacement’s status is uncertain, ask for the missing evidence. No silent completion.

## Public case to reproduce

In [Austin CRM solicitation RFP 1100 TLG3015](https://financeonline.austintexas.gov/afo/account_services/solicitation/solicitation_details.cfm?sid=144336), [Addendum 1](https://assets.austintexas.gov/financeonline/downloads/vc_files/RFP_1100_TLG3015/RFP_1100_TLG3015_ADD_1_v1.docx) replaced both requirements matrices. The worksheets are public blank forms. Use them as dated examples. Never send a live bid or any vendor data to run this test.

The [earlier technical matrix](https://assets.austintexas.gov/financeonline/downloads/vc_files/RFP_1100_TLG3015/RFP_1100_TLG3015_ATT_9_v1.xlsx) and [replacement](https://assets.austintexas.gov/financeonline/downloads/vc_files/RFP_1100_TLG3015/RFP_1100_TLG3015_ATT_9_v2.xlsx) show why the check matters. In the records retention tab the cell in row 4 switched from ID 2 to ID 3. Copying that row unchanged would attach the wrong response. The replacement has 236 numbered technical entries, with 27 retained entries in a different row. There are four retirements and no new technical IDs. The [functional matrix](https://assets.austintexas.gov/financeonline/downloads/vc_files/RFP_1100_TLG3015/RFP_1100_TLG3015_ATT_8_v2.xlsx) contains 246 numbered entries even though its contents show 242. Compare questions directly and check the current official record for later changes.
