# frozen_string_literal: true

class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy

  validates :name, presence: true
  validates :email, presence: true
  validates :whatsapp_number, presence: true

  validates :password,
            presence: true,
            password_strength: {
              min_length: 8,
              require_uppercase: true,
              require_lowercase: true,
              require_number: true,
              require_special_char: true,
              no_spaces: true,
              no_accents: true,
              no_common_passwords: true,
              no_user_info: true
            }

  validates :email,
            format: { with: URI::MailTo::EMAIL_REGEXP },
            uniqueness: { case_sensitive: false }

  validates :phone_number,
            uniqueness: true,
            if: -> { phone_number.present? }

  validates :whatsapp_number,
            uniqueness: true

  validates :document_number,
            uniqueness: true,
            if: -> { document_number.present? }

  validates :document_type,
            inclusion: { in: %w[CPF CNPJ] },
            if: -> { document_number.present? }

  validate :validate_document_number, if: -> { document_number.present? }
  validate :validate_phone_number, if: -> { phone_number.present? }
  validate :validate_whatsapp_number

  enum :role, user: 'user', admin: 'admin'

  private

  def validate_document_number
    return if document_type.blank?

    case document_type
    when 'CPF'
      errors.add(:document_number, 'inválido para CPF') unless CPF.valid?(document_number)
    when 'CNPJ'
      errors.add(:document_number, 'inválido para CNPJ') unless CNPJ.valid?(document_number)
    end
  end

  def validate_phone_number
    errors.add(:phone_number, 'inválido') unless Kontact.valid?(phone_number, country: :brazil)
  end

  def validate_whatsapp_number
    errors.add(:whatsapp_number, 'inválido') unless Kontact.valid?(whatsapp_number, country: :brazil)
  end
end
