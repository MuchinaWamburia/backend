Task.destroy_all
Appointment.destroy_all
BabyLog.destroy_all

Task.create([
  { title: "Buy baby diapers", description: "Local shop", due_date: Date.today, completed: false },
  { title: "Doctor appointment", description: "Pediatric check-up", due_date: Date.today + 1, completed: false }
])

Appointment.create([
  { title: "Pediatric check-up", date: Date.today + 1, time: "10:00", notes: "Bring vaccination card" },
  { title: "Postpartum check-up", date: Date.today + 3, time: "14:00", notes: "Discuss recovery progress" }
])

BabyLog.create([
  { log_type: "Feeding", time: Time.now - 2.hours, notes: "Breastfeeding 20 mins" },
  { log_type: "Sleeping", time: Time.now - 1.hour, notes: "Napped 30 mins" },
  { log_type: "Diaper", time: Time.now, notes: "Wet diaper" }
])
puts "Database seeded successfully!"