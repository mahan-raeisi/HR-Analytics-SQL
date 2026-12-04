# A few things I found

These numbers are from the Atlas Labs training dataset and not from a real company's HR system

## Overtime

There are 416 employees marked as working overtime and 127 of them have `Attrition = 'Yes'`, which gives a 30.5% attrition rate

Without overtime, the count is 110 out of 1,054, or 10.4%

That's a large difference, so I'd check it by role and department before saying anything about why people left

## Job role

Sales Representative had 33 departures out of 83 employees, or 39.8%

I included employee counts next to the rates because percentages are easy to overinterpret when groups are small

## Time at the company

In the 0–2 year group, 146 of 491 employees had left, compared with 32 of 587 in the 6–10 year group

I'd be interested in looking at the onboarding process and early employee experience, but these numbers alone don't explain the reasons for leaving

## Performance reviews

The performance table has 6,709 records but the records belong to 1,280 people

That means 190 employees have no performance review in this copy of the dataset

This is why some queries count distinct employees and others first select the latest review using `ROW_NUMBER()`

## One limitation I kept in mind

I can group employees by their hire year, but I cannot chart actual departures by year from this data because there is no confirmed departure date

The analysis is descriptive, so the recommendations are things to investigate rather than claims of cause and effect
