# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

["Apuntes", "Libros", "Herramientas", "Laboratorio", "Servicios", "Otros"].each do |nombre|
    Category.find_or_create_by!(name: nombre)
end

# Cuenta de administrador de demostración. Idempotente: se crea si no existe y, si existe,
# se asegura de que siga siendo administradora, esté activa y tenga la contraseña indicada.
# Se ejecuta en cada arranque del contenedor (bin/docker-entrypoint), así existe siempre en Render.
# El correo y la contraseña se pueden cambiar con las variables de entorno ADMIN_DEMO_EMAIL y ADMIN_DEMO_PASSWORD.
admin_email = ENV.fetch("ADMIN_DEMO_EMAIL", "admindemo@uc.cl")
admin_password = ENV.fetch("ADMIN_DEMO_PASSWORD", "123")

admin = Credential.find_or_initialize_by(email: admin_email)
admin_user = admin.user || User.new(name: "Admin Demo")
admin_user.assign_attributes(status: "activo", average_rating: admin_user.average_rating.presence || 5.0)
admin_user.save!

admin.user = admin_user
admin.role = "administrador"
admin.password = admin_password unless admin.persisted? && admin.valid_password?(admin_password)
# validate: false porque la contraseña de demo es más corta que el mínimo de Devise (8 caracteres).
admin.save!(validate: false)
