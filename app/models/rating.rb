class Rating < ApplicationRecord
  belongs_to :request
  belongs_to :rater, class_name: "User"
  belongs_to :rated, class_name: "User"
end
