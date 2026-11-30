# E-BARANGAY: BARANGAY ONLINE DOCUMENT REQUEST AND RECORDS MANAGEMENT SYSTEM

<<<<<<< HEAD
How to run the website?

First Step:

    Docker Desktop should be running in the background
    
        - This allows the database and backend to run in port 3000

        - Run database first then the backend

Second Step:

    Run the frontend using port 5500
    
    For Laptop: Run frontend in VS Code first to initialize the port 5500 then open your browser and enter this in your browser url address: "http://localhost:5500/"
    
    For Mobile: The port 5500 should initialized first before opening your browser and enter the ipv4 address of the host device (laptop) (e.g. http://192.168.1.22:5500/)

        Note: IPv4 Address of the host device may vary depending on which wifi is the device connected.
=======
Residents can submit and track document requests. Staff can review requests, manage documents, record releases, publish announcements, and view reports.

<p align="center">
  <a href="https://developer.mozilla.org/en-US/docs/Web/HTML"><img src="https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white" alt="HTML5"></a>
  <a href="https://developer.mozilla.org/en-US/docs/Web/CSS"><img src="https://img.shields.io/badge/CSS3-1572B6?style=for-the-badge&logo=css3&logoColor=white" alt="CSS3"></a>
  <a href="https://developer.mozilla.org/en-US/docs/Web/JavaScript"><img src="https://img.shields.io/badge/JavaScript-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black" alt="JavaScript"></a>
  <a href="https://nodejs.org/"><img src="https://img.shields.io/badge/Node.js-339933?style=for-the-badge&logo=nodedotjs&logoColor=white" alt="Node.js"></a>
  <a href="https://expressjs.com/"><img src="https://img.shields.io/badge/Express-000000?style=for-the-badge&logo=express&logoColor=white" alt="Express"></a>
  <a href="https://www.mysql.com/"><img src="https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL"></a>
</p>

<p align="center">
  <a href="https://github.com/wenwen-nini/E-Barangay/stargazers"><img src="https://img.shields.io/github/stars/wenwen-nini/E-Barangay?style=for-the-badge" alt="Star this repository"></a>
  <a href="https://github.com/wenwen-nini/E-Barangay/fork"><img src="https://img.shields.io/github/forks/wenwen-nini/E-Barangay?style=for-the-badge" alt="Fork this repository"></a>
  <a href="https://github.com/wenwen-nini/E-Barangay/issues/new"><img src="https://img.shields.io/badge/Report%20an-Issue-red?style=for-the-badge" alt="Report an issue"></a>
</p>

<p align="center">
  <a href="#visual-proof"><img src="https://img.shields.io/badge/-Visual%20Proof-2f81f7?style=for-the-badge" alt="Visual proof"></a>
  <a href="#quick-start"><img src="https://img.shields.io/badge/-Quick%20Start-2f81f7?style=for-the-badge" alt="Quick start"></a>
  <a href="#core-features-and-architecture"><img src="https://img.shields.io/badge/-Features%20%26%20Architecture-2f81f7?style=for-the-badge" alt="Core features and architecture"></a>
  <a href="#contribution"><img src="https://img.shields.io/badge/-Contribution-2f81f7?style=for-the-badge" alt="Contribution"></a>
</p>

## Visual Proof

<p align="center">
  <img src="readme%20asset/image.png" alt="Screenshot of the E-Barangay landing page" width="100%">
</p>

## Quick Start

### Prerequisites

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) with Docker Compose
- Visual Studio Code with the Live Server extension, or another static file server

### 1. Configure the backend

Create `backend/.env.docker` (a local, git-ignored file) with:

```env
PORT=3000
DB_HOST=db
DB_PORT=3306
DB_USER=barangay_user
DB_PASSWORD=e_barangay
DB_NAME=e_barangay
SESSION_SECRET=replace-this-with-a-long-random-value
```

> **Before deployment:** The database credentials must match the values in `docker-compose.yml`. Replace the local defaults and use a strong session secret outside local development.

### 2. Start the backend and database

From the project root, start the services:

```sh
docker compose up --build
```

Docker Compose starts MySQL and the Express backend; the backend container uses Node.js 22. On first startup with a fresh database volume, MySQL initializes the schema from `backend/config/e_barangay_database.sql`.

The backend listens on port `3000`; API routes are under `/api`. To stop the services, press `Ctrl+C` and run `docker compose down`.

### 3. Serve the frontend

The frontend is static and is not part of the Docker Compose services.

1. Open the project root in Visual Studio Code.
2. Open `frontend/index.html` and choose **Open with Live Server**. Set its port to `5500` if needed.
3. Open `http://127.0.0.1:5500/frontend/index.html` in your browser.

The frontend API URL is currently set to `http://192.168.1.22:3000/api` in `frontend/js/config/apiConfig.js`. For local development on the same machine, set it to:

```javascript
export const API_BASE_URL = "http://127.0.0.1:3000/api";
```

The backend currently allows requests from `http://127.0.0.1:5500` and `http://192.168.1.22:5500`. If the frontend uses a different address or port, update the allowed origins in `backend/app.js`.

> **Staff access:** Public registration creates resident accounts only. A staff account must already exist in the database to use the staff portal.

## Core Features and Architecture

The application has two role-based experiences:

| Role | Main activities |
| --- | --- |
| Resident | Browse documents and requirements, submit requests and supporting files, check request status, receive notifications, and view announcements. |
| Staff | Review and process requests, verify requirements, manage documents and announcements, record document releases, and review analytics. |

Residents and staff use the same sign-in page. Residents can register themselves; staff accounts must be created separately.

### Features

<details>
<summary><strong>Resident portal</strong></summary>

- Register and sign in to a resident account.
- Browse available documents and their requirements.
- Submit a request with purpose, copy count, and supporting files.
- Track request status and status history.
- Upload corrected requirements when a request is returned.
- View notifications and mark them as read.
- View announcements and manage profile and notification preferences.

</details>

<details>
<summary><strong>Staff portal</strong></summary>

- View and process resident requests, including reviewing uploaded requirements.
- Move requests through review, approval, rejection, or return for correction.
- Record identity checks and release approved documents.
- Manage the document catalog and its requirements.
- Create, publish, update, and archive announcements.
- View request reports and analytics.

</details>

<details>
<summary><strong>System behavior</strong></summary>

- **Notifications:** Request status changes and published announcements can notify residents.
- **Announcements:** Expired announcements are archived automatically by a scheduled job.
- **File uploads:** JPEG, PNG, and PDF files are accepted, up to 5 MB per file and 10 files per upload.
- **Password security:** Passwords are stored as bcrypt hashes.

</details>

### Request workflow

1. **Resident:** Choose an available document and review its requirements.
2. **Resident:** Submit a request with the required files.
3. **Staff:** Review the request and uploaded requirements. Starting a review assigns the request to that staff member.
4. **Staff:** Approve, reject, or return the request for corrections.
5. **Staff:** For approved requests, complete the release verification checklist and record the release.
6. **Resident:** Follow request updates and notifications in the resident portal.

### Architecture and technology

| Part | Technologies |
| --- | --- |
| Frontend | HTML, CSS, JavaScript |
| Backend | Node.js, Express |
| Database | MySQL |
| Sessions and uploads | Express sessions, Multer |

### Project layout

```text
.
├── backend/
│   ├── config/          # Database connection and schema
│   ├── controllers/     # Request handlers
│   ├── jobs/            # Scheduled background jobs
│   ├── middleware/      # Authentication and upload middleware
│   ├── models/          # Database operations
│   └── routes/          # API routes
├── frontend/
│   ├── css/             # Stylesheets
│   ├── js/              # Page logic, services, and shared utilities
│   └── pages/           # Resident, staff, and public pages
├── docker-compose.yml
└── README.md
```

## Contribution

The roles and contributions below are based on the project study.

| Photo | Member | Role | Contributions |
| --- | --- | --- | --- |
| <img src="readme%20asset/aguho.png" alt="Aguho, Alwynn L." width="96"> | **Aguho, Alwynn L.** | Project Head / Developer | Project management and documentation; database; authentication, request processing, document management, notifications, reports and analytics; system integration. |
| <img src="readme%20asset/mapalad.png" alt="Mapalad, Nell John Cedrick J." width="96"> | **Mapalad, Nell John Cedrick J.** | System Tester / Reviewer / Documenter | System review; testing modules, logging defects and fixes, and preparing project documentation. |
| &nbsp; | **Mendoza, Allana Maryse R.** | Front-end Designer | Frontend pages for the landing page, sign-in and registration, dashboards, document catalog, document requests and tracking, and announcements. |
>>>>>>> 58861da (Refactored readme file)
