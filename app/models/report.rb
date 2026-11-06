class Report < ApplicationRecord
  belongs_to :reporter, class_name: "User"
  belongs_to :reported_user, class_name: "User"
  belongs_to :reportable, polymorphic: true, optional: true
  belongs_to :reviewed_by, class_name: "User", optional: true
  has_many :notifications, dependent: :destroy

  enum :reason, { harassment: 0, fraud: 1, spam: 2, inappropriate_content: 3, impersonation: 4, other: 5 },
       prefix: true, validate: true

  enum :status, { pending: 0, under_review: 1, resolved: 2, dismissed: 3 }, prefix: true

  validates :description, presence: true
  validates :reporter_id, uniqueness: {
    scope: [ :reportable_type, :reportable_id ],
    message: "ya reportaste este contenido"
  }
  validate :cannot_report_yourself

  after_create :notify_admins

  def tipo
    if reportable_type == "Message"
      "Mensaje"
    elsif reportable_type == "Post"
      "Publicación"
    elsif reportable_type == "User"
      "Usuario"
    end
  end

  private

    def cannot_report_yourself
      errors.add(:base, "No puedes reportarte a ti mismo") if reporter_id == reported_user_id
    end

  def notify_admins
    Credential.where(role: "administrador").includes(:user).find_each do |admin|
      Notification.create!(user: admin.user, report: self, read: false, kind: tipo)
    end
  end
end
