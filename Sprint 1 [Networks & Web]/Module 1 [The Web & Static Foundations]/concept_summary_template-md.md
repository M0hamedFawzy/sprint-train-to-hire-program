# Concept Summary & Workflow Plan: Dot Bookstore Lead Capture

**Project:** Dot Bookstore - Book Club Waitlist  
**Team:** Discoverability Team, LitSphere  
**Prepared For:** Priya (Product Manager), Marketing Director  
**Prepared By:** [Learner Name], Junior Backend Developer  
**Date:** [Insert Date]  

---

## 1. Limitations of Current Static Site
*Instructions: Write a clear, non-technical explanation for the marketing team detailing why our current purely static HTML/CSS website cannot capture, process, or save user email addresses for the waitlist.*

[Write your explanation here]


## 2. GET vs POST Requests
*Instructions: Explain the difference between HTTP GET and HTTP POST requests. Specify which method must be used for securely submitting our user data from the browser to our server, and why.*

[Write your explanation here]


## 3. Google Forms vs Custom Backend
*Instructions: Provide a written evaluation comparing the use of a lightweight, third-party solution (like embedding a Google Form) versus building a custom backend script specifically for the Dot Bookstore waitlist.*

**Option A: Embedded Google Form**
* **Pros:** [List advantages]
* **Cons:** [List disadvantages]

**Option B: Custom Backend Script**
* **Pros:** [List advantages]
* **Cons:** [List disadvantages]

**Evaluation & Recommendation:** 
[Write your recommendation here based on LitSphere's goals]


## 4. Proposed Lead Capture Workflow
*Instructions: Create a step-by-step text-based diagram (or numbered workflow) detailing how the proposed contact form captures data on the client side, sends it to the server via the network, and structures/saves that data (e.g., appended as a new row in a CSV file).*

**Step-by-Step Data Flow:**
1. **Client (Browser):** [Describe action]
2. **Network (Request):** [Describe action]
3. **Server (Processing):** [Describe action]
4. **Storage (CSV):** [Describe action]

*Example CSV Structure:*
```csv
timestamp,email_address,opt_in_status
[Data will map here]
```


## 5. Data Validation Plan
*Instructions: Specify at least two basic client-side validation rules to ensure data quality before the form is even submitted to our LitSphere backend.*

* **Rule 1:** [e.g., Require an '@' symbol in the email address input field]
* **Rule 2:** [Define a second validation rule]