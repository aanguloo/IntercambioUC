class Admin::DashboardController < Admin::BaseController
  def index
    @cantidad_usuarios = User.count
    @cantidad_categorias = Category.count
    @cantidad_posts = Post.count
    @cantidad_usuarios_baja_calificacion = User.low_average_rating.no_suspendidos.count
    @cantidad_usuarios_suspendidos = User.where(status: "suspendido").count
    @cantidad_reportes = Report.count
  end
end
