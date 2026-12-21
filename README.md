# Amazon Review Analysis in R

A first-year group coding assignment from DCU's Digital Business Tools module (SB106, 2024). We used R to explore what makes an Amazon product review "helpful".

## What the code does
- Loads review data (star rating, helpfulness, total helpful votes received, verified purchase) from Excel with `readxl`
- Checks the structure and summary statistics, and validates columns for missing or non-numeric values
- Visualises the data with **ggplot2**: histograms of stars and helpful votes, scatter plots of stars against helpfulness, and a pie chart of verified vs unverified purchases
- Fits **linear regression** models (`lm`) of helpfulness on stars and total helpful votes, then refits them with zero-helpfulness reviews filtered out

## Files
| File | Description |
|---|---|
| `Group_6_R_Script.R` | Final group script: data checks, ggplot2 charts and regression |
| `Amazon_Project_R_Code.R` | My exploratory script: base R and ggplot2 histograms, two regression models, and filtered re-fits |
| `Group6.xlsx` | Dataset |
| `Full Finished Code.png` | Screenshot of the finished script in RStudio |

## Output
![Distribution of stars](images/distribution-of-stars.png)
![Stars vs helpful votes](images/stars-vs-helpful-votes.png)
![Stars vs helpfulness](images/stars-vs-helpfulness.png)
![Total helpful votes](images/total-helpful-votes.png)
![Verified vs not verified](images/verified-vs-not-verified.png)

*Seán Keenan · BSc Digital Business & Innovation, Dublin City University*
