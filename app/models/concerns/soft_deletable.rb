module SoftDeletable
  extend ActiveSupport::Concern

  included do
    scope :kept, -> { where(discarded_at: nil) }
    scope :discarded, -> { where.not(discarded_at: nil) }
  end

  def discard!
    if discarded_at.present?
      errors.add(:base, 'Já está desativado')
      return
    end

    update_attribute(:discarded_at, Time.current)
  end

  def reactive
    update_attribute(:discarded_at, nil)
  end

  def restore
    reactive
  end

  def discarded?
    discarded_at.present?
  end

  def active?
    !discarded?
  end
end
