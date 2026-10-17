class Rating < ApplicationRecord
  belongs_to :request
  belongs_to :rater, class_name: "User"
  belongs_to :rated, class_name: "User"
  validates :rater_id, uniqueness: { scope: :request_id }
  after_create :update_rated_average

  private

    def update_rated_average
      rated.update(
        average_rating: rated.ratings_received.average(:score)
      )
    end
end
