require "test_helper"

class CategoryTest < ActiveSupport::TestCase
  
  test "should save valid category" do
    category = categories(:one)
    result = category.save
    assert result, "Did not save valid category"
  end

  test "should not save category without name" do
    category = categories(:three)
    result = category.save
    assert_not result, "Saved the category without a name"
  end

  test "should not save category with duplicate name" do
    category1 = categories(:four)
    category1.save
    category2 = categories(:two)
    result = category2.save
    assert_not result, "Saved the category with a duplicate name"
  end

end
