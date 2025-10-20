require_relative "app/models/patient"
require_relative "app/models/room"
require_relative "app/repositories/patient_repository"

# ty = Patient.new({name: "Ty"})
# ty = Patient.new({cured: false, name: "Ty"})
# ty = Patient.new(cured: false, name: "Ty")
# matt = Patient.new(name: "Matt")
# koni = Patient.new(name: "Koni")

# vip_room = Room.new(capacity: 2)

# vip_room.add_patient(ty)
# vip_room.add_patient(matt)
# vip_room.add_patient(koni)

# p vip_room.patients
# p matt.room.full?
# p koni

haruna = Patient.new(name: "Haruna")
csv = "data/patients.csv"
patient_repo = PatientRepository.new(csv)
# patient_repo.create(haruna)


# p patient_repo