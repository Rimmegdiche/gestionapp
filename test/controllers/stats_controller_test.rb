require "test_helper"

class StatsControllerTest < ActionDispatch::IntegrationTest
  test "should get statistics" do
    get stats_statistics_url
    assert_response :success
  end

  test "should get charts" do
    get stats_charts_url
    assert_response :success
  end
end
