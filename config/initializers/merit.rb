# Use this hook to configure merit parameters
Merit.setup do |config|
  # Check rules on each request or in background
  # config.checks_on_each_request = true

  # Add application observers to get notifications when reputation changes.
  # config.add_observer 'MyObserverClassName'

  # Define :user_model_name. This model will be used to grant badge if no
  # `:to` option is given. Default is 'User'.
  # config.user_model_name = 'User'

  # Define :current_user_method. Similar to previous option. It will be used
  # to retrieve :user_model_name object if no `:to` option is given. Default
  # is "current_#{user_model_name.downcase}".
  # config.current_user_method = 'current_user'
  config.checks_on_each_request = true
  config.user_model_name = "User"
  config.current_user_method = "current_user"
end

Rails.application.reloader.to_prepare do
  [
    { id: 1, name: "registro", description: "Registrarse",
      custom_fields: { titulo: "Bienvenido/a", imagen: "logros/registro.png" } },
    { id: 2, name: "primera-publicacion", description: "Crear 1 publicación",
      custom_fields: { titulo: "Primera publicación", imagen: "logros/primera_publicacion.png" } },
    { id: 3, name: "primer-mensaje", description: "Enviar un mensaje",
      custom_fields: { titulo: "Rompiendo el hielo", imagen: "logros/primer_mensaje.png" } },
    { id: 4, name: "primer-intercambio", description: "Concretar un intercambio o préstamo",
      custom_fields: { titulo: "Trato hecho", imagen: "logros/primer_intercambio.png" } },
    { id: 5, name: "primera-calificacion", description: "Calificar a un usuario",
      custom_fields: { titulo: "Crítico/a", imagen: "logros/primera_calificacion.png" } }
  ].each do |attrs|
    next if Merit::Badge.all.any? { |badge| badge.id == attrs[:id] }
    Merit::Badge.create!(attrs)
  end
end
# Create application badges (uses https://github.com/norman/ambry)
# Rails.application.reloader.to_prepare do
#   badge_id = 0
#   [{
#     id: (badge_id = badge_id+1),
#     name: 'just-registered'
#   }, {
#     id: (badge_id = badge_id+1),
#     name: 'best-unicorn',
#     custom_fields: { category: 'fantasy' }
#   }].each do |attrs|
#     Merit::Badge.create! attrs
#   end
# end
