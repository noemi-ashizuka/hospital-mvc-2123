class Room
  attr_reader :patients
  attr_accessor :id

  class CapacityReachedError < StandardError; end

  def initialize(attributes = {})
    @id = attributes[:id]
    @capacity = attributes[:capacity] || 0 # integer
    @patients = attributes[:patients] || [] # array of patient instances
  end

  def full?
    @patients.size == @capacity
  end

  def add_patient(patient)

    # raise StandardError.new("Room is full") if full?
    raise CapacityReachedError, "Room is full" if full?

    patient.room = self # room instance that we call this method on
    @patients << patient
  end
end

# User.create(name: "...". email: "...")
