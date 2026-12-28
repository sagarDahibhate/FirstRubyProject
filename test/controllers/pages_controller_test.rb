require "test_helper"

class PagesControllerTest < ActionDispatch::IntegrationTest
  test "home page links to about page" do
    get root_path

    assert_response :success
    assert_select "a[href=?]", about_path, text: "About"
  end
end
