# Clear existing data
puts "Cleaning database..."
Exam.destroy_all
MedicalRecord.destroy_all
Appointment.destroy_all
AvailableSlot.destroy_all
Pet.destroy_all
User.destroy_all

puts "Creating users..."

# Create veterinarians
vet1 = User.create!(
  email: "dr.smith@vetclinic.com",
  password: "password123",
  password_confirmation: "password123",
  name: "Dr. John Smith",
  phone: "555-0101",
  role: :veterinarian
)

vet2 = User.create!(
  email: "dr.johnson@vetclinic.com",
  password: "password123",
  password_confirmation: "password123",
  name: "Dr. Sarah Johnson",
  phone: "555-0102",
  role: :veterinarian
)

# Create pet owners
owner1 = User.create!(
  email: "john.doe@example.com",
  password: "password123",
  password_confirmation: "password123",
  name: "John Doe",
  phone: "555-0201",
  role: :owner
)

owner2 = User.create!(
  email: "jane.smith@example.com",
  password: "password123",
  password_confirmation: "password123",
  name: "Jane Smith",
  phone: "555-0202",
  role: :owner
)

puts "Creating pets..."

# Create pets for owner1
pet1 = Pet.create!(
  name: "Max",
  species: "Dog",
  breed: "Golden Retriever",
  birth_date: 3.years.ago,
  weight: 30.5,
  owner: owner1
)

pet2 = Pet.create!(
  name: "Luna",
  species: "Cat",
  breed: "Siamese",
  birth_date: 2.years.ago,
  weight: 4.2,
  owner: owner1
)

# Create pets for owner2
pet3 = Pet.create!(
  name: "Charlie",
  species: "Dog",
  breed: "Beagle",
  birth_date: 5.years.ago,
  weight: 12.0,
  owner: owner2
)

puts "Creating available slots for veterinarians..."

# Dr. Smith's schedule (Monday to Friday, 9 AM - 5 PM)
(1..5).each do |day|
  AvailableSlot.create!(
    veterinarian: vet1,
    day_of_week: day,
    start_time: "09:00",
    end_time: "17:00"
  )
end

# Dr. Johnson's schedule (Monday to Saturday, 10 AM - 6 PM)
(1..6).each do |day|
  AvailableSlot.create!(
    veterinarian: vet2,
    day_of_week: day,
    start_time: "10:00",
    end_time: "18:00"
  )
end

puts "Creating appointments..."

# Create some appointments
Appointment.create!(
  pet: pet1,
  veterinarian: vet1,
  scheduled_at: 2.days.from_now.change(hour: 10, min: 0),
  status: :confirmed,
  notes: "Regular checkup"
)

Appointment.create!(
  pet: pet2,
  veterinarian: vet1,
  scheduled_at: 3.days.from_now.change(hour: 14, min: 30),
  status: :pending,
  notes: "Vaccination"
)

Appointment.create!(
  pet: pet3,
  veterinarian: vet2,
  scheduled_at: Date.today.change(hour: 11, min: 0),
  status: :confirmed,
  notes: "Follow-up visit"
)

puts "Creating medical records..."

# Create medical records
record1 = MedicalRecord.create!(
  pet: pet1,
  veterinarian: vet1,
  visit_date: 1.month.ago,
  diagnosis: "Healthy. Regular checkup completed.",
  treatment: "No treatment required",
  prescription: "None"
)

record2 = MedicalRecord.create!(
  pet: pet2,
  veterinarian: vet1,
  visit_date: 2.weeks.ago,
  diagnosis: "Mild ear infection",
  treatment: "Ear drops administered",
  prescription: "Continue ear drops twice daily for 7 days"
)

puts "Creating exams..."

# Create exams
Exam.create!(
  medical_record: record1,
  exam_type: "Blood Test",
  exam_date: 1.month.ago,
  results: "All values within normal range"
)

Exam.create!(
  medical_record: record2,
  exam_type: "Physical Examination",
  exam_date: 2.weeks.ago,
  results: "Ear canal inflammation detected"
)

puts "Seed data created successfully!"
puts "\nTest Accounts:"
puts "Veterinarian 1: dr.smith@vetclinic.com / password123"
puts "Veterinarian 2: dr.johnson@vetclinic.com / password123"
puts "Owner 1: john.doe@example.com / password123"
puts "Owner 2: jane.smith@example.com / password123"
