class Task < ApplicationRecord
  validates :title, presence: true
  # validate :finish_date_cannot_be_in_the_past

  before_create :set_status_as_pending
  before_save :check_status

  STATUS_OPTIONS = %w[pending finished]
  enum :status, STATUS_OPTIONS

  # def finish_date_cannot_be_in_the_past
  #   return if finish_date.blank?

  #   errors.add(:finish_date, "Cannot be in the past") if finish_date < DateTime.now
  # end

  private

  def set_status_as_pending
    self.status = "pending"
  end

  def check_status
    if status == "finished" && finish_date.blank?
      self.finish_date = DateTime.now
    end
  end
end
