# Lead Capture Workflow: Dot Bookstore Waitlist

**Project:** Dot Bookstore – Book Club Waitlist  
**Prepared for:** Priya Patel, Product Manager for Discoverability  
**Prepared by:** Mohamed Fawzy, Junior Backend Developer  
**Date:** 23 December 2026

---

## 1. Proposed Client–Server Data Flow

The browser is the **client**: it displays the form and collects the visitor's input. The backend is the **server**: it receives the submission, checks it, and saves valid records. This is similar to filling in a sign-up slip at a bookstore: the visitor completes the slip, sends it to the staff member, and the staff member checks and records it.

```text
        CLIENT — Visitor's Browser
        --------------------------
        1. Visitor enters an email address
           and ticks the waitlist opt-in box.
                         |
                         v
        2. Browser checks the form fields.
           If valid, the visitor submits.
                         |
                         v
        NETWORK — HTTPS Request
        -----------------------
        3. Browser sends an HTTP POST request
           to the backend waitlist endpoint.
           The form data is in the request body.
                         |
                         v
        SERVER — LitSphere Backend
        --------------------------
        4. Server receives the submission.
        5. Server validates the email and
           confirms that opt-in is true.
        6. Server adds a timestamp and prepares
           a correctly formatted CSV row.
                         |
                         v
        STORAGE — Server-Side CSV File
        --------------------------------
        7. Server appends the new row to the
           waitlist CSV file.
                         |
                         v
        SERVER → CLIENT — Response
        --------------------------
        8. Server returns a success or error
           response; the browser shows a message.
```

## 2. Client-Side Validation

The browser should check the form before sending the request:

- **Required email:** The email field cannot be left empty. Use an email input (for example, `type="email"`) so the browser can check the basic email format, including the presence of an `@` symbol.
- **Required opt-in:** The visitor must tick a clearly worded checkbox confirming that they want to receive book club updates.
- **Trim spaces:** Remove accidental spaces at the beginning and end of the entered email before submission.

These checks help visitors correct mistakes early, but they are not a security boundary. Users can bypass browser validation, so the server must repeat the important checks.

## 3. Server-Side Processing

When the backend receives the POST request, it should:

1. Confirm that the request contains an email address and an opt-in value.
2. Trim surrounding whitespace and validate the email format again.
3. Reject the submission if the email is missing, invalid, or the visitor has not opted in.
4. Add the submission timestamp on the server rather than trusting a timestamp supplied by the browser.
5. Escape or correctly encode CSV fields so commas, quotation marks, or line breaks in input cannot corrupt the file.
6. Append the record to the CSV file and return a clear response to the browser.

For example, a successful submission could return a `201 Created` response. Invalid input could return a `400 Bad Request` response with a helpful message.

## 4. CSV Storage Plan

For the initial prototype, store the waitlist in a CSV file with one row per accepted sign-up.

**CSV columns:**

```csv
timestamp,email_address,opt_in_status
2026-12-23T10:00:00Z,reader@example.com,true
```

The example row is illustrative only; it is not a real customer record.

- `timestamp`: date and time when the server accepted the submission, preferably in UTC.
- `email_address`: the validated email address provided by the visitor.
- `opt_in_status`: whether the visitor explicitly agreed to receive waitlist updates.

The server should create the header row when the file is first created, then append each accepted submission as a new row. The CSV must be stored on the server in a location that cannot be downloaded directly as a public website file. Access should be restricted to authorized staff, and the file should be backed up and retained only as long as needed.

CSV is simple for an initial, low-volume prototype. If submissions become frequent or multiple requests may write at the same time, LitSphere should use a database or marketing platform instead.

## 5. Important Security Notes

- Use **HTTPS** so email addresses are encrypted while travelling between the browser and server.
- Use **POST** for the form submission; remember that POST alone does not provide encryption.
- Validate data on the server even when the browser has already checked it.
- Do not place the CSV file in the public website directory or expose it through a download URL.
- Collect only the information needed for the waitlist and make the opt-in purpose clear to visitors.
