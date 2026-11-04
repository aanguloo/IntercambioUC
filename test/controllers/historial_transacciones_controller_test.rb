require "test_helper"

class HistorialTransaccionesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get historial_transacciones_index_url
    assert_response :success
  end
end
