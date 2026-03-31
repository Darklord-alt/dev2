# Volunteam – AI-Enabled Volunteer Matching Platform (MVP)

Volunteam is a web-based volunteer matching platform designed to connect nonprofit organizations with skilled volunteers through structured, time-bound projects. The platform focuses on simplifying volunteer recruitment for nonprofits while helping volunteers find opportunities aligned with their skills and causes.

This repository contains the **Minimum Viable Product (MVP)** implementation and supporting documentation.

---

## Project Status

🟡 **In Development – MVP Phase**

### In Scope (MVP)
- Volunteer and Nonprofit portals
- Shared centralized database
- Project creation, posting, and application flow
- Skill and cause-based matching algorithm
- Dashboards for both user types

### Out of Scope (Future Phases)
- Donations and payments
- Advanced analytics
- Full real-time messaging
- Mobile apps

---

## Project Goals

- Centralize volunteer opportunities in one platform
- Enable nonprofits to post skill-based projects
- Match volunteers using skills and causes of interest
- Support short-term, structured volunteer engagements
- Build a scalable foundation for future AI enhancements

---

## Key Features

### Volunteer Portal
- Sign up (Registration), log in, and profile management
- Add skills, education, causes, and languages
- Multi-select causes of interest
- View matched projects
- Apply for projects
- Track application and project completion status

### Nonprofit Portal
- Organization and user profile management
- Create, edit, save, and post project templates
- View volunteer applications
- Select volunteers for projects
- Mark projects as completed or archived

---

## Project Management

- Project states: Draft, Posted, Expired, Cancelled
- Project templates with required skills and availability
- Application workflow linking volunteers to projects
- Completion workflow triggering feedback

---

## Matching Algorithm (MVP)

**Inputs**
- Volunteer skills (multi-select)
- Volunteer causes (multi-select)
- Project required skills
- Project cause category

**Logic**
- Cause Match: 50%
- Skill Match: 50%
- Projects ranked by match score
- If a volunteer selects all causes, matching is based on skills only

---

## Technology Stack (Proposed for MVP)

### Frontend
- React
- Responsive, mobile-friendly UI
- Accessibility-aware design (AODA considerations)

### Backend
- Node.js with RESTful APIs
- Secure authentication and authorization
- Modular service structure

### Database
- Relational database (PostgreSQL recommended)
- Centralized schema shared across portals
- Taxonomy-based skills and causes
- Indexed queries for performance

### AI (Planned / Optional)
- Enhanced matching logic
- Recommendation improvements
- Intelligent project summaries

---

## Core Data Entities

- Users (Volunteers & Nonprofit Users)
- Nonprofit Organizations
- Projects
- Applications
- Skills (taxonomy)
- Causes (taxonomy)
- Languages & Proficiency Levels
- Feedback & Ratings
- Audit Logs

---

## MVP Functional Requirements Summary

- Secure user registration and login
- Profile creation and editing
- Project creation and management
- Volunteer application and selection
- Skill and cause-based project matching
- Dashboards for volunteers and nonprofits
- Global search and sorting

---

## Repository Usage

This repository is intended for:
- Team collaboration
- MVP feature development
- Requirement traceability
- Academic and stakeholder review

Contributors are expected to:
- Follow agreed coding standards
- Commit clear, atomic changes
- Document assumptions and design decisions

---

## Compliance & Governance

- NDA required for all contributors
- Intellectual Property terms to be defined before deployment
- Portfolio usage permitted after official launch with approval
- Security and accessibility best practices encouraged

---

## Future Enhancements

- In-platform messaging between matched users
- Email and notification system
- Donations and fundraising modules
- Analytics and reporting dashboards
- AI-powered recommendations
- Community discussion boards
- Mobile-first optimizations

---

## Ownership

**Organization:** Volunteam  
**Project Type:** Web Development with AI  
**Status:** MVP under development  

---

## License

This project is developed for educational and pilot purposes.  
Commercial use, redistribution, or production deployment requires explicit authorization from Volunteam.
