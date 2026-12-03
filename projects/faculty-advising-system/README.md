# Faculty Advising System

A full-stack advising system designed to assist Anoka Technical College faculty with advising students.
The site allows users to search through a database of available classes, add classes to a student's schedule,
and save and export the finished schedule to a student database.

This project was created as the capstone project in tandem with two other people. The focus was to create a
system that school faculty can easily use regardless of technical aptitude.


## Features

- Secure login for faculty (users are stored in the database)
- Database for student and class information
- Search classes by name or course ID
- Filter between core and general education classes
- Load student information to automatically populate the schedule tables and student form with available data
- Schedule table organized by semester, which classes can be dragged into from the class list
- Form showing student information, with one or more areas of emphasis
- Overview table that shows class names across all semesters at once
- Automatic core and gen ed credit totals
- Save function that adds new students to the database, or updates existing students
- Bulk import of students from a text/CSV file
- Export feature that downloads a stylized schedule (PDF)
- Notepad for per-student advising notes


## Technologies Used

- HTML5, CSS3, JavaScript (front end)
- Node.js with Express (server)
- express-session (login sessions)
- cors
- mysql2 (database driver)
- MySQL (database)
- html2pdf.js (schedule export, loaded from a CDN)

### HTML
HTML is used to structure the site's login and advising interfaces.

### CSS
CSS is used for the site's overall layout and visual design.

### JavaScript
JavaScript provides the site's interactive functionality, including:
- Searching through students and classes
- Dragging classes from the class list to the schedule table
- Populating the table and form from existing selected student data

### MySQL
MySQL provides a database for student information, prioritizing security so that student
information is only available to logged-in faculty.

MySQL is also used for class data. Security wasn't as big a focus there, but the database
still provides an organized environment to keep the many class options.


## Project Structure

```
faculty-advising-system/
│
├── api/
│   ├── database/
│   │   └── db.js            # MySQL connection pool
│   └── server.js            # Express server and API routes
│
├── database/
│   ├── schema.sql           # Creates the database, user, and tables
│   └── seed.sql             # Demo classes, students, and login
│
├── html/
│   ├── index.html           # Advising page
│   ├── login.html           # Login page
│   ├── login_script.js
│   ├── login_style.css
│   ├── script.js
│   ├── styles.css
│   └── assets/              # Images (e.g. magnifying-glass.png)
│
├── package.json
└── README.md
```


## Getting Started (Setup / Restoring the Site)

Use these steps to get the site running on a new or returning machine.

### 1. Prerequisites
- [Node.js](https://nodejs.org/) (current LTS)
- MySQL Server, installed and running

### 2. Install dependencies
From the project root:

```bash
npm install express cors mysql2 express-session
```

### 3. Set up the database
The `database/` folder contains everything needed to build the database. From the project root:

```bash
mysql -u root -p < database/schema.sql
mysql -u root -p advisingdb < database/seed.sql
```

- `schema.sql` creates the `advisingdb` database, the `adviser` MySQL user, and the `users`, `classinfo` and `studentinfo` tables.
- `seed.sql` loads demo data: a sample class catalog, three fictional students, and a demo login.

Both files are safe to re-run. The `adviser` password in `schema.sql` matches `api/database/db.js`; if you change one, change the other.

All student, class and login data in this project is demo data.

### 4. Log in with the demo account
After seeding, sign in with **username `demo`** and **password `demo1234`**.

To add another faculty login, passwords are stored as a SHA-256 hex hash:

```sql
INSERT INTO users (username, password_hash)
VALUES ('jsmith', SHA2('ChooseAPassword', 256));
```

### 6. Start the server
From the project root:

```bash
node api/server.js
```

You should see `Server running on port 3000` and `Connected to MySQL!`.
If you see `Database connection failed`, check that MySQL is running and that the credentials in `db.js` are correct.

### 7. Open the site
Go to **http://localhost:3000/login.html** and sign in with **username `demo`** and **password `demo1234`** or with the user you created .

### Troubleshooting
- **`Cannot find module '...'`**: a dependency is missing; re-run step 2.
- **`Cannot GET /login.html`**: the static folder change in step 5 hasn't been made.
- **`Database connection failed`**: MySQL isn't running or the `db.js` credentials are wrong.
- **Login always fails**: confirm `seed.sql` was run (or the user exists in `users`) and that `password_hash` was created with `SHA2(..., 256)`.
- **Classes list is empty**: `seed.sql` hasn't been run, or the `type` values don't match the toggle button text (`Core` / `Gen Ed`).
- **Export doesn't work**: the PDF library loads from a CDN, so an internet connection is required.


## How It Works

### Login
The login screen provides a way to keep the student information available only to faculty.
If the advising page is opened without logging in, no information will be loaded, because every
data route on the server requires a logged-in session.

Faculty accounts are stored in the `users` table of the database.

### Student Table
The student table is used as a place to save student information. It includes:
- Student Name (first and last)
- Student ID (starID)
- Area(s) of Emphasis
- Date Started
- Schedule (stored as JSON in the `Classes` column)
- Notes

### Class Table
The class table is used to keep classes organized and accessible. It includes:
- Class Name
- Class ID
- Class Type (Gen Ed or Core)
- Credits Worth

### Student Information Form
The student information form provides a simple UI to display student information that can be understood by the adviser and student alike. The form includes:
- Student's Name
- Student's ID
- Core and Gen Ed credits earned
- Area(s) of Emphasis
- Started Date

Credits are calculated automatically according to the completion status of each class.

### Advising Table
The advising table provides a way for faculty to work with their student to create and edit their schedule. The table includes:
- Class Name
- Class ID
- Credits Worth
- Completion Status

The table is organized by semester, and more semesters can be added if more than 4 are needed.

### Notepad
The notepad can be opened by clicking Notes along the top header.
It provides a way for faculty to write down anything regarding the student they're advising.
The note is saved to that student's information and can be referred to in future sessions.
Timestamps can also be added automatically.

### Importing Students
Click **Import** in the header and upload a `.txt` or `.csv` file with one student per line:

```
StarID, First Name, Last Name, Started Date, Area of Emphasis 1 | Area of Emphasis 2
```

Multiple areas of emphasis are separated with `|`. Existing students with the same StarID are updated.

### Exporting
Click **Export** to download a stylized copy of the student's schedule as a PDF.


## What I Learned

This project was my first experience with full-stack web development, database integration, and working alongside a client.

### Full Stack Development
This was my first look at full stack development. I gained a great foundation in what Node.js is capable of and how the
front end and back end interact.

### Database Integration
I learned how to securely connect websites to databases and how to structure the database to best work with websites,
such as using the login screen to also log into the database.

### Working Alongside Clients
This was the first project where I worked directly alongside a client, giving me a new perspective on building sites.

### User Experience
I spent significant time refining the layout and interaction of the site, making sure to cover the client's wants and needs, and
asking questions to both help the client narrow down their needs and help us get a better understanding of what they're looking for.


## Future Improvements
- Allow students to log in and view their schedule through the site
- Create an easier way for administration to add new users, instead of manually adding them to the database
- Add a way to bulk remove students (bulk add is available through Import)
- An easier way to update and change classes
- Move database credentials and the session secret into environment variables
- Use salted password hashing (bcrypt) instead of plain SHA-256


## Author
Braeden Carlson (with Lynda Ofurie and Justin Day)
