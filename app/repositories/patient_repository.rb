require 'csv'

class PatientRepository
  def initialize(csv_file_path, room_repository)
    @room_repository = room_repository
    @next_id = 1
    @csv_file_path = csv_file_path
    @patients = [] # array of patient instances
    load_csv if File.exist?(@csv_file_path)
  end

  def create(patient)
    patient.id = @next_id
    @next_id += 1
    @patients << patient
    save_csv
  end

  private

  def load_csv
    CSV.foreach(@csv_file_path, headers: :first_row, header_converters: :symbol) do |row|
      # p row[:name]
      # translate the data to the correct data type
      p row
      row[:id] = row[:id].to_i
                    # "false" ==  "true"   => false
                    # "true"  == "true"    => true
      row[:cured] = row[:cured] == "true"
      # p row

      # get an instance od a room from the id in the csv file
      p room_id = row[:room_id].to_i # integer
      # in room repository you have a .find(id) method -> finds the instance if given an id
      row[:room] = @room_repository.find(room_id) # -> gives us back an instance of a room

      # create instances with the data from the row
      patient = Patient.new(row)
      @patients << patient
      @next_id = patient.id + 1
    end
  end

  def save_csv
    CSV.open(@csv_file_path, "wb") do |csv|
      csv << ["id", "name", "cured", "room_id"]
      @patients.each do |patient|
        csv << [patient.id, patient.name, patient.cured?, patient.room.id]
      end
    end
  end
end
