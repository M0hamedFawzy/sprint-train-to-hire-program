# Concept Summary: Dot Bookstore Lead Capture

**Project:** Dot Bookstore – Book Club Waitlist  
**Prepared for:** Priya Patel, Product Manager for Discoverability  
**Team:** Discoverability Team, LitSphere  
**Prepared by:** Mohamed Fawzy, Junior Backend Developer  
**Date:** 23 December 2026

---

## 1. Static Site Limitations

The current Dot Bookstore page is built with static HTML and CSS. It can display the book club information and show an email sign-up area, but it cannot process submissions or save email addresses by itself. At the moment, the page tells visitors that data collection is inactive, so the marketing team is receiving traffic without collecting waitlist leads.

Think of the website as a bookstore window: it can display books and tell people what is coming, but there is no staff member or sign-up desk to take a visitor's details and record them. To collect leads, the site needs to send the form submission to a service that can receive, validate, and store it. That service could be a third-party form platform or a backend maintained by LitSphere.

## 2. GET vs POST Requests

HTTP methods tell the server what the browser wants to do:

- **GET** is mainly used to request information from a server, such as loading a page. Data included in a GET URL can appear in browser history, server logs, and copied links, so it is not appropriate for submitting email addresses.
- **POST** is used to send data to a server, such as submitting a waitlist form. The form data is sent in the request body rather than being added to the URL, making POST the appropriate method for this submission.

The waitlist form should use **POST over HTTPS**. An important distinction: POST does not encrypt information on its own. HTTPS protects the data while it travels between the visitor's browser and the server. The backend must still validate the submission and protect the stored information.

## 3. Solution Comparison

### Option A: Embedded Google Form

**Pros**
- Quick to create and launch, with little or no backend development.
- Responses are collected by Google and can be reviewed or exported.
- Useful for testing demand or running a small waitlist quickly.

**Cons**
- Less control over the form's appearance and the sign-up experience.
- The data and form workflow depend on a third-party service.
- Connecting submissions to LitSphere's own systems or future marketing workflows may be less flexible.

### Option B: Custom Backend Script

**Pros**
- The form can match the Dot Bookstore design and provide a consistent visitor experience.
- LitSphere controls validation, consent handling, and how submissions are stored.
- The workflow can later connect to a database, CRM, or email marketing platform.

**Cons**
- Requires development, hosting, and ongoing maintenance.
- LitSphere becomes responsible for securing the endpoint and protecting the collected personal data.
- A simple CSV file is suitable only for an initial, low-volume prototype; it is not an ideal long-term store for high traffic or concurrent submissions.

### Evaluation & Recommendation

An embedded Google Form is the fastest option if the immediate priority is to start collecting sign-ups with minimal development. However, for a branded Dot Bookstore experience and more control over future integrations, I recommend a lightweight custom backend workflow.

The proposed first version can validate submissions and append them to a server-side CSV file. The CSV should be kept outside the publicly served website files, with access restricted to authorized staff. If the waitlist grows, LitSphere should move the records to a database or a dedicated marketing platform. A Google Form remains a reasonable temporary option if the team needs to launch before the custom workflow is ready.
