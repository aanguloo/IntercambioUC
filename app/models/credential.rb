class Credential < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  belongs_to :user
  attr_accessor :name
  validates :role, presence: true
  validates :role, inclusion: { in: %w[estudiante administrador] }
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
end
