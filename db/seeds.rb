# Clear existing data
Appointment.destroy_all
DoctorHospital.destroy_all
User.destroy_all
Hospital.destroy_all

# Create Hospitals
hospital1 = Hospital.create!(
  name: "City General Hospital",
  address: "123 Main St, New York, NY 10001",
  phone: "212-555-0100",
  email: "info@citygeneral.com"
)

hospital2 = Hospital.create!(
  name: "Memorial Medical Center",
  address: "456 Oak Ave, New York, NY 10002",
  phone: "212-555-0200",
  email: "contact@memorial.com"
)

hospital3 = Hospital.create!(
  name: "St. Mary's Hospital",
  address: "789 Pine Rd, New York, NY 10003",
  phone: "212-555-0300",
  email: "info@stmarys.com"
)

# Create Admin
admin = User.create!(
  email: "admin@hospital.com",
  password: "password123",
  role: :admin,
  first_name: "Admin",
  last_name: "User",
  phone: "212-555-0001"
)

# Create Doctors
doctor1 = User.create!(
  email: "dr.smith@hospital.com",
  password: "password123",
  role: :doctor,
  first_name: "John",
  last_name: "Smith",
  phone: "212-555-0002"
)

doctor2 = User.create!(
  email: "dr.johnson@hospital.com",
  password: "password123",
  role: :doctor,
  first_name: "Sarah",
  last_name: "Johnson",
  phone: "212-555-0003"
)

doctor3 = User.create!(
  email: "dr.williams@hospital.com",
  password: "password123",
  role: :doctor,
  first_name: "Michael",
  last_name: "Williams",
  phone: "212-555-0004"
)

# Create Patients
patient1 = User.create!(
  email: "patient1@email.com",
  password: "password123",
  role: :patient,
  first_name: "Alice",
  last_name: "Brown",
  phone: "212-555-1001"
)

patient2 = User.create!(
  email: "patient2@email.com",
  password: "password123",
  role: :patient,
  first_name: "Bob",
  last_name: "Davis",
  phone: "212-555-1002"
)

patient3 = User.create!(
  email: "patient3@email.com",
  password: "password123",
  role: :patient,
  first_name: "Carol",
  last_name: "Miller",
  phone: "212-555-1003"
)

# Assign doctors to hospitals
# Doctor 1 works at all three hospitals
DoctorHospital.create!(doctor: doctor1, hospital: hospital1)
DoctorHospital.create!(doctor: doctor1, hospital: hospital2)
DoctorHospital.create!(doctor: doctor1, hospital: hospital3)

# Doctor 2 works at hospital 1 and 2
DoctorHospital.create!(doctor: doctor2, hospital: hospital1)
DoctorHospital.create!(doctor: doctor2, hospital: hospital2)

# Doctor 3 works only at hospital 3
DoctorHospital.create!(doctor: doctor3, hospital: hospital3)

# Create sample appointments
# Pending appointment (can be rejected - more than 4 hours away)
Appointment.create!(
  patient: patient1,
  doctor: doctor1,
  hospital: hospital1,
  appointment_date: 2.days.from_now,
  status: :pending,
  notes: "Regular checkup"
)

# Pending appointment (cannot be rejected - less than 4 hours away)
Appointment.create!(
  patient: patient2,
  doctor: doctor1,
  hospital: hospital2,
  appointment_date: 3.hours.from_now,
  status: :pending,
  notes: "Urgent consultation"
)

# Confirmed appointment
Appointment.create!(
  patient: patient3,
  doctor: doctor2,
  hospital: hospital1,
  appointment_date: 1.week.from_now,
  status: :confirmed,
  notes: "Follow-up visit"
)

# Rejected appointment
Appointment.create!(
  patient: patient1,
  doctor: doctor3,
  hospital: hospital3,
  appointment_date: 3.days.from_now,
  status: :rejected,
  notes: "Initial consultation",
  rejection_reason: "Doctor on vacation"
)

puts "Seed data created successfully!"
puts "\nTest Credentials:"
puts "Admin: admin@hospital.com / password123"
puts "Doctor 1: dr.smith@hospital.com / password123"
puts "Doctor 2: dr.johnson@hospital.com / password123"
puts "Doctor 3: dr.williams@hospital.com / password123"
puts "Patient 1: patient1@email.com / password123"
puts "Patient 2: patient2@email.com / password123"
puts "Patient 3: patient3@email.com / password123"
