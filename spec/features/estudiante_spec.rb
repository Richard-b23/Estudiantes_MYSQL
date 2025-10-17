require 'rails_helper'

RSpec.feature "Crear Estudiante", type: :feature do
  scenario "Usuario crea un nuevo estudiante correctamente" do
    visit new_estudiante_path

    fill_in "Nombres", with: "Juan"
    fill_in "Apellidos", with: "Pérez"
    fill_in "Carrera", with: "Ingeniería"
    fill_in "Carnet", with: "A12345"

    click_button "Create Estudiante"

    expect(page).to have_text("Estudiante was successfully created")
    expect(page).to have_text("Juan")
  end
end
