# Helpers de presentación del design system neumorfista (ver DESIGN.md).
# Solo generan markup: no consultan ni cambian datos, salvo +landing_posts+ (lectura).
module UiHelper
  ICONS_PATH = Rails.root.join("app/assets/images/icons")

  MODALIDADES = {
    "prestamo" => "Préstamo",
    "intercambio" => "Intercambio",
    "servicio" => "Servicio"
  }.freeze

  # SVG inline (hereda currentColor). Los archivos vienen del Figma (íconos Lucide).
  def icon(name, size: 20, label: nil, css: nil)
    svg = UiHelper.icon_source(name.to_s)
    return "".html_safe unless svg

    classes = [ "icon", "icon--#{File.basename(name.to_s)}", css ].compact.join(" ")
    attrs = %(class="#{classes}" width="#{size}" height="#{size}")
    attrs += if label
      %( role="img" aria-label="#{ERB::Util.html_escape(label)}")
    else
      %( aria-hidden="true" focusable="false")
    end
    svg.sub(/\swidth="[^"]*"\s+height="[^"]*"/, " #{attrs}").html_safe
  end

  def self.icon_source(name)
    @icon_cache ||= {}
    return @icon_cache[name] if @icon_cache.key?(name) && !Rails.env.development?

    path = ICONS_PATH.join("#{File.basename(name)}.svg")
    @icon_cache[name] = path.exist? ? path.read.gsub(/\s(?:id)="[^"]*"/, "") : nil
  end

  def modalidad_label(value)
    MODALIDADES.fetch(value.to_s.downcase, value.to_s.humanize)
  end

  def modalidad_badge(value)
    return if value.blank?

    key = value.to_s.downcase
    tag.span(modalidad_label(value), class: "badge badge--#{MODALIDADES.key?(key) ? key : 'neutral'}")
  end

  def estado_badge(estado)
    return if estado.blank?

    variant =
      case estado.to_s.downcase
      when "disponible", "completada", "aceptada", "aceptado" then "success"
      when "rechazada", "cancelada", "no disponible" then "danger"
      else "neutral"
      end
    tag.span(estado, class: "badge badge--#{variant}")
  end

  # Link de navegación con aria-current="page" en la página actual o en sus rutas hijas con id
  # (p. ej. /chats/5 marca "Chats"; /posts/new no marca "Catálogo").
  # section: true marca toda la sección (p. ej. cualquier página bajo /admin).
  def nav_link(label, path, section: false, **options)
    child = section ? %r{\A#{Regexp.escape(path)}(/|\z)} : %r{\A#{Regexp.escape(path)}/\d+(/|\z)}
    current = current_page?(path) || (path != root_path && request.path.match?(child))
    # data-text: el CSS reserva el ancho de la versión en negrita, así el subnav no se corre al cambiar de página.
    link_to label, path, **options, class: [ "subnav__link", options[:class] ].compact.join(" "),
                                   aria: { current: (current ? "page" : nil) }, data: { text: label }
  end

  # Atributos ARIA para un campo con errores: aria-invalid + aria-describedby al mensaje.
  def field_error_aria(record, attribute)
    return {} if record.errors[attribute].empty?

    { invalid: true, describedby: field_error_id(record, attribute) }
  end

  def field_error_id(record, attribute)
    "#{record.model_name.param_key}_#{attribute}_error"
  end

  def avatar(user, size: nil)
    initials = user&.name.to_s.split.map { |part| part[0] }.first(2).join.presence || "?"
    tag.span(initials, class: [ "avatar", ("avatar--#{size}" if size) ].compact.join(" "), aria: { hidden: true })
  end

  # Índice para la animación escalonada: style="--i: N".
  def stagger(index)
    "--i: #{index.to_i}"
  end

  # Porcentaje para las estrellas CSS (.stars) a partir de una nota de 0 a 5.
  def stars(rating)
    pct = ((rating.to_f / 5) * 100).clamp(0, 100).round
    tag.span(class: "stars", style: "--pct: #{pct}%", role: "img",
             aria: { label: "#{number_with_precision(rating.to_f, precision: 1)} de 5 estrellas" })
  end

  # Publicaciones recientes para la landing (solo lectura).
  def landing_posts(limit: 6)
    Post.en_catalogo.includes(images: { file_attachment: :blob }).order(created_at: :desc).limit(limit)
  end

  # Primera imagen adjunta de una publicación, o nil.
  def post_cover(post)
    post.images.detect { |image| image.file.attached? }
  end
end
