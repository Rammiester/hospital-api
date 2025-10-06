# Hospital Management System (API)

Lightweight Rails API for managing hospitals, doctors, patients, and appointments.

## Summary

This repository implements a backend API that supports:

- JWT authentication (login/logout).
- User roles: admin, doctor, patient.
- Hospitals and doctor–hospital assignments.
- Appointment lifecycle: create (patient), confirm/reject (doctor/admin), status tracking.
- Email notifications for appointment confirmed/rejected (uses `deliver_later`).
- Health check endpoint.

## What’s implemented

- Rails API controllers for authentication, hospitals, and appointments.
- `User` model with `has_secure_password` and role enum (`admin`, `doctor`, `patient`).
- `Hospital`, `DoctorHospital` (join), and `Appointment` models with validations and associations.
- Appointments: enums for status, future-date validation, role checks, hospital-doctor membership validation, and scopes (`upcoming`, `past`).
- `AppointmentMailer` with HTML views for confirmed and rejected notifications.
- Migrations that create users, hospitals, doctor_hospitals, and appointments with foreign keys and indices.

## Quick start (developer)

Requirements

- Ruby (matching the project/Gemfile), Bundler
- A database configured in `config/database.yml` (e.g. PostgreSQL or MySQL)
- Node/Yarn only if you add frontend assets (this is API-only by default)

Basic setup

```bash
# install gems
bundle install

# create and migrate database
bin/rails db:create db:migrate db:seed

# run the Rails API server
bin/rails server -p 3000
```

Notes

- The repository includes `config/credentials` and `master.key` — ensure your Rails credentials are correctly set for production secrets and mailer config.
- Emails are sent with `deliver_later`; configure your ActiveJob adapter (e.g. Sidekiq or async) and mailer settings.

## Authentication

- Login: `POST /login` with `email` and `password` — returns a JWT token and user info.
- Logout: `DELETE /logout` (no server-side token revocation implemented by default).
- Send the token on authenticated requests with the header:

```
Authorization: Bearer <token>
```

## Important API endpoints

- Health check: `GET /health` — returns `OK`.

Hospitals
- `GET /hospitals` — list hospitals (includes doctors)
- `GET /hospitals/:id` — hospital details
- `GET /hospitals/:id/doctors` — doctors at a hospital

Appointments
- `GET /appointments` — list appointments for the authenticated user (filters: `status`, `upcoming=true`, `past=true`)
- `GET /appointments/:id` — appointment details
- `POST /appointments` — create appointment (patients only) — body: `appointment[doctor_id]`, `appointment[hospital_id]`, `appointment[appointment_date]`, `appointment[notes]`
- `PATCH /appointments/:id/confirm` — confirm a pending appointment (doctor or admin)
- `PATCH /appointments/:id/reject` — reject a pending appointment (doctor or admin), provide `rejection_reason`

## Emails

- `AppointmentMailer` sends confirmation and rejection emails. Templates are in `app/views/appointment_mailer/`.
- Emails are queued with `deliver_later` — configure ActiveJob adapter and queue worker in your environment.

## Tests

- If tests are present, run the test suite with the project’s test command, for example:

```bash
# rails test (Minitest)
bundle exec rails test

# or if RSpec is used
bundle exec rspec
```

## Contributing

- Open issues or PRs for bugs and feature requests.
- Keep changes small and add tests for new behavior.

## License

- Add your license here.

---

