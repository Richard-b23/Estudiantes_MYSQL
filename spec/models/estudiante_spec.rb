require 'rails_helper'

RSpec.describe Estudiante, type: :model do
  it { should validate_presence_of(:nombres) }
  it { should validate_presence_of(:apellidos) }
  it { should validate_presence_of(:carrera) }
  it { should validate_presence_of(:carnet) }

  it "valida la unicidad del carnet" do
    Estudiante.create!(
      nombres: "Juan",
      apellidos: "Pérez",
      carrera: "Ingeniería",
      carnet: "A12345"
    )

    estudiante2 = Estudiante.new(
      nombres: "Luis",
      apellidos: "Gómez",
      carrera: "Arquitectura",
      carnet: "A12345"
    )

    expect(estudiante2).not_to be_valid
    expect(estudiante2.errors[:carnet]).to include("has already been taken")
  end
end
