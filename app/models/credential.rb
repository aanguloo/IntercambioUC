class Credential < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  belongs_to :user
  attr_accessor :name
  validates :role, presence: true
  validates :role, inclusion: { in: %w[estudiante administrador] }
  validates :email, format: { with: /\A[^@\s]+@(estudiante\.uc\.cl|uc\.cl)\z/,
    message: "Solo se acepta correo institucional" }
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  def admin?
    role == "administrador"
  end

  def student?
    role == "estudiante"
  end

  def active_for_authentication?
    super && !user.suspended?
  end

  def inactive_message
    !user.suspended? ? super : :suspended
  end
  
end
