# The Skool – Analysis of MYH decisions 2025

The purpose of this project is to help The Skool make data-driven decisions
by analysing MYH's decisions on YH applications (application round 2025).

## Data
- Source: MYH, "Resultat ansökningsomgång 2025" (Excel file)
- Sheet: Tabell 3 (1,184 applications)

## Tools
DuckDB, VS Code, Git/GitHub, Excel

## Project structure
| File | Content |
|---|---|
| `sql/00_load_data.sql` | Loads Tabell 3 into DuckDB |
| `sql/01_basic_eda.sql` | Uppgift 1 (1a–1i) |
| `sql/02_data_driven_decisions.sql` | Uppgift 2 (2a–2c) |
| `databaser_presentation.pdf` | Slides in PDF |
| `images/` | Screenshots used in this README |

## Uppgift 1 – Basic EDA

### 1a) Number of applications per education area, sorted by the most applications

In total, there are 1,184 applications in the 2025 application round.

| Education area | Applications |
|---|---|
| Ekonomi, administration och försäljning | 239 |
| Teknik och tillverkning | 221 |
| Data/IT | 220 |

Together, these three areas have more than half of all applications (57%).
Data/IT is in third place, only one application behind Teknik och tillverkning.
This shows that Data/IT is a popular area with a lot of competition.
The area with the fewest applications is Juridik, with only 4.


### 1b) Number of APPROVED applications per education area

The education area with the most approved applications is Teknik och tillverkning, with 117.

| Education area | Approved | All applications |
|---|---|---|
| Teknik och tillverkning | 117 | 221 |
| Ekonomi, administration och försäljning | 86 | 239 |
| Samhällsbyggnad och byggteknik | 71 | 180 |

Ekonomi, administration och försäljning had the most applications (239),
but it is only in second place for approved applications (86).

The biggest difference is in Data/IT. It had 220 applications,
but only 31 were approved. This is about 14%, the lowest approval rate of all areas.

For The Skool, this means that it is hard to get a Data/IT application
approved. A strong application is very important in this area.



### 1c) Number of REJECTED applications per education area

Data/IT has the most rejected applications of all areas: 189 of 220.
This means that about 86% of all Data/IT applications were rejected.

| Education area | Rejected | All applications |
|---|---|---|
| Data/IT | 189 | 220 |
| Ekonomi, administration och försäljning | 153 | 239 |
| Samhällsbyggnad och byggteknik | 109 | 180 |

Teknik och tillverkning had almost the same number of applications
as Data/IT (221), but only 103 were rejected.

Note: approved + rejected is not always the same as all applications.
One application in Teknik och tillverkning was withdrawn (Återkallad).

For The Skool, this confirms the result from 1b:
Data/IT is the hardest area to get an application approved in.



### 1d) Number of APPROVED applications per education name in Data/IT

There are 31 approved applications in Data/IT, but they have 30 different names.
Only one education name was approved twice: Technical Operations Specialist.
All other names were approved only once.

Because almost every name is unique, it is more useful to look at themes:

| Theme | Approved | Examples |
|---|---|---|
| IT security | 7 | Cyber Security Engineer, IT-säkerhetsspecialist |
| Cloud and IT infrastructure | 4 | IT-infrastrukturtekniker - Moln & Säkerhet |
| Game development | 4 | Game Developer, Spelutvecklare |
| Data and AI | 4 | Data Scientist, AI-utvecklare med fokus på maskininlärning |
| Software testing | 3 | Mjukvarutestare, QA Engineer |

Note: some names look the same but are written in different ways,
for example "IT-säkerhetsspecialist" and "IT-Säkerhetsspecialist".
SQL sees these as two different names, because of the capital letter.

For The Skool, IT security is the strongest theme among approved
Data/IT educations.


### 1e) Number of REJECTED applications per education name in Data/IT

There are 189 rejected applications in Data/IT, with 129 different names.
I used trim() to remove extra spaces at the end of some names.

| Education name | Rejected |
|---|---|
| Fullstack Developer | 6 |
| Pythonutvecklare inriktning AI | 5 |
| Webbutvecklare inom .NET | 5 |
| .NET-utvecklare | 4 |
| DevOps Engineer | 4 |
| Data Engineer | 4 |
| Data engineer | 4 |
| IT-säkerhetsanalytiker | 4 |
| IT-projektledare | 4 |

"Data Engineer" and "Data engineer" are the same education, but written
in different ways. Together, Data Engineer was rejected 8 times
and approved 0 times.

When we compare 1d and 1e, some themes stand out:

| Theme (word in the name) | Rejected | Approved |
|---|---|---|
| AI | 29 | 1 |
| .NET | 18 | 1 |
| Data Engineer | 8 | 0 |

For The Skool, this means that many providers apply for the same popular
educations, like AI and .NET, but very few get approved. These areas
seem to have too many applications compared to the need.


### 1f) Number of APPROVED applications per education provider and education name in Data/IT

The result has 31 rows, and every row has the number 1.
This means that each provider got each education approved only once.

It is more interesting to look at which providers got the most approvals:

| Education provider | Approved in Data/IT |
|---|---|
| Nackademin Aktiebolag | 7 |
| Göteborgs Stad, Yrgo | 2 |
| EC Utbildning AB Malmö | 2 |
| IT-Högskolan Sverige AB | 2 |
| TUC Sweden AB - Yrkeshögskola | 2 |
| Medieinstitutet i Sverige AB | 2 |
| IT-Högskolan Stockholm AB | 2 |

Nackademin is the clear leader, with 7 of the 31 approved
Data/IT applications (about 23%).

68 providers applied in Data/IT, but only 19 got at least one approval.

Note: the column is "administrative unit", so one company can appear
more than once. For example, EC Utbildning has separate units in
Stockholm, Malmö and Göteborg.

For The Skool, Nackademin is the biggest competitor in Data/IT.
It can be useful to study what makes their applications successful.



### 1g) Top 5 counties by number of approved applications

| County (län) | Approved |
|---|---|
| Västra Götaland | 89 |
| Stockholm | 89 |
| Skåne | 45 |
| Jönköping | 19 |
| Östergötland | 18 |

Västra Götaland and Stockholm share first place, with 89 approved
applications each. Together with Skåne, the three biggest regions
in Sweden have most of the approvals.

Note: 103 approved applications have the value "Flera kommuner"
(several municipalities) instead of a county. These are not one county,
so I removed them from the top 5 with a WHERE condition.

Stockholm had many more applications than Västra Götaland (273 vs 203),
but the same number of approvals. This means that only about 33%
of applications in Stockholm were approved, compared to 44%
in Västra Götaland. For The Skool, Stockholm has the most competition.



### 1h) Share of distance and campus-based educations per education area

| Education area | Applications | Distance % | Campus % |
|---|---|---|---|
| Hälso- och sjukvård samt socialt arbete | 127 | 72.4 | 27.6 |
| Samhällsbyggnad och byggteknik | 180 | 60.6 | 39.4 |
| Teknik och tillverkning | 221 | 55.7 | 44.3 |
| Ekonomi, administration och försäljning | 239 | 42.7 | 57.3 |
| Data/IT | 220 | 24.5 | 75.5 |
| Kultur, media och design | 52 | 7.7 | 92.3 |

In total, 554 applications are for distance education (47%)
and 630 are campus-based (53%).

Health care has the highest share of distance education among
the big areas (72%). Data/IT is very different: 3 out of 4
Data/IT applications are campus-based.

Note: some areas are very small. For example, Journalistik och
information has 80% distance, but only 5 applications.
Percentages for small groups can be misleading.


### 1i) Number of educations that contain the word "AI"

37 different education names contain the word "AI".
Together, they have 48 applications.

I used LIKE '%AI%', because LIKE is case-sensitive. With ILIKE,
the result was too high, because it also found words like "Sustainable"
and "Supply Chain", which are not AI educations.

Most AI applications are in Data/IT (30 of 48), but AI also appears
in Ekonomi, administration och försäljning (10) and
Teknik och tillverkning (6).

Only 2 of the 48 AI applications were approved (about 4%).

For The Skool, AI is a very popular word in applications,
but it does not help to get approved.



## Uppgift 2 – Data-driven decisions

### 2a) Which providers apply the most in Data/IT? (window function)

**Question:** Which education providers sent the most applications in Data/IT?

**Why this is interesting for The Skool:** These providers are the most
active competitors in Data/IT. It is good for The Skool to know who
they compete with.

**SQL:** I used the window function RANK() to give each provider a place,
based on the number of applications.

| Rank | Education provider | Applications |
|---|---|---|
| 1 | Jensen Education School AB | 15 |
| 2 | IT-Högskolan Sverige AB | 13 |
| 2 | EC Utbildning AB Stockholm | 13 |
| 4 | Nackademin Aktiebolag | 12 |
| 5 | IT-Högskolan Stockholm AB | 10 |
| 5 | Medieinstitutet i Sverige AB | 10 |

RANK() gives the same place to providers with the same number.
That is why there are two providers in place 2, and no place 3.

Jensen Education sent the most applications (15), but none of them
were approved. Nackademin sent fewer (12), but got 7 approved
(see 1f). For The Skool, this shows that many applications
do not mean success. The quality of each application is more important.



### 2b) Which providers applied in Data/IT but got no approval? (set operation)

**Question:** Which education providers applied for Data/IT educations
but did not get any application approved?

**Why this is interesting for The Skool:** It shows how hard Data/IT is.
If many providers fail, The Skool should prepare its applications
very carefully before applying in this area.

**SQL:** I used the set operation EXCEPT. The first SELECT gives all
providers that applied in Data/IT. The second SELECT gives all providers
that got at least one approval. EXCEPT removes the second list
from the first list.

68 providers applied in Data/IT, and 19 got at least one approval.
That means 49 providers (72%) got no approval at all.
Two examples with many applications and no approval:
Jensen Education School AB (15) and Chas Academy AB (7).

For The Skool, this means that almost 3 out of 4 providers
that tried Data/IT got nothing approved.


### 2c) Do security educations in Data/IT get approved more often? (regex function)

**Question:** What is the approval rate for IT security educations,
compared to all Data/IT educations?

**Why this is interesting for The Skool:** In 1d, IT security was the
biggest theme among approved Data/IT educations. If security
educations have a better chance, it can be a smart area for The Skool.

**SQL:** Education names are in both Swedish and English, so I used
the regex function regexp_matches() to search for three words at the
same time: "säkerhet", "security" and "cyber". The | sign means "or",
and the 'i' option makes the search case-insensitive.

| Group (Data/IT) | Applications | Approved | Approval rate % |
|---|---|---|---|
| Security educations | 32 | 8 | 25.0 |
| All Data/IT educations | 220 | 31 | 14.1 |

Security educations have a much higher approval rate than Data/IT
in general: 25% compared to 14%. For comparison, AI educations had
only about 4% approved (see 1i).

For The Skool, IT security looks like a better choice than AI
for a new Data/IT education.

## Summary
- Data/IT is popular, but only 14% of applications were approved – the lowest rate of all areas.
- AI educations have a very low approval rate (about 4%).
- IT security has a better chance (25%).
- Many applications do not mean success: Jensen sent 15 Data/IT applications and got 0 approved, Nackademin sent 12 and got 7.

## LLM usage
I used for help with writing the explanation texts in this README and in the slides. Claude also helped me write the queries
in Uppgift 2. I have tested all queries and I can explain them.
