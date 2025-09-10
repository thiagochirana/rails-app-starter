# frozen_string_literal: true

class PasswordStrengthValidator < ActiveModel::EachValidator
  DEFAULT_OPTIONS = {
    min_length: 8,
    max_length: 16,
    require_uppercase: true,
    require_lowercase: true,
    require_number: true,
    require_special_char: true,
    no_spaces: true,
    no_accents: true,
    no_common_passwords: true,
    no_user_info: true
  }.freeze

  COMMON_PASSWORDS = Set.new(%w[
                               password 123456 12345678 123456789 123123
                               senha senha123 brasil brasil123 qwerty
                               admin admin123 welcome 123qwe abc123
                             ]).freeze

  def initialize(options = {})
    super(DEFAULT_OPTIONS.merge(options))
  end

  def validate_each(record, attribute, value)
    return if value.blank?

    validate_length(record, attribute, value)
    validate_composition(record, attribute, value)
    validate_common_passwords(record, attribute, value) if options[:no_common_passwords]
    validate_user_info(record, attribute, value) if options[:no_user_info]
  end

  private

  def validate_length(record, attribute, value)
    min = options[:min_length]
    max = options[:max_length]

    if value.length < min
      record.errors.add(attribute, I18n.t('errors.messages.too_short', count: min))
    elsif value.length > max
      record.errors.add(attribute, I18n.t('errors.messages.too_long', count: max))
    end
  end

  def validate_composition(record, attribute, value)
    if options[:require_uppercase] && !value.match?(/[A-ZÀ-ÖØ-Þ]/)
      record.errors.add(attribute, I18n.t('errors.messages.password.require_uppercase'))
    end

    if options[:require_lowercase] && !value.match?(/[a-zà-öø-ÿ]/)
      record.errors.add(attribute, I18n.t('errors.messages.password.require_lowercase'))
    end

    if options[:require_number] && !value.match?(/\d/)
      record.errors.add(attribute, I18n.t('errors.messages.password.require_number'))
    end

    if options[:require_special_char] && !value.match?(%r{[!@#$%^&*()_+{}\[\]:;"'<>,.?/\\|`~-]})
      record.errors.add(attribute, I18n.t('errors.messages.password.require_special_char'))
    end

    if options[:no_spaces] && value.match?(/\s/)
      record.errors.add(attribute, I18n.t('errors.messages.password.no_spaces'))
    end

    return unless options[:no_accents] && value.match?(/[^\x00-\x7F-]|ç|Ç/)

    record.errors.add(attribute, I18n.t('errors.messages.password.no_accents'))
  end

  def validate_common_passwords(record, attribute, value)
    return unless COMMON_PASSWORDS.include?(value.downcase)

    record.errors.add(attribute, I18n.t('errors.messages.password.too_common'))
  end

  def validate_user_info(record, attribute, value)
    return unless record.respond_to?(:email) || record.respond_to?(:name)

    user_info = []
    user_info << record.email.split('@').first if record.respond_to?(:email) && record.email.present?
    user_info << record.name.downcase.split if record.respond_to?(:name) && record.name.present?

    user_info = user_info.flatten.uniq.reject { |info| info.length < 3 }

    user_info.each do |info|
      if value.downcase.include?(info.downcase)
        record.errors.add(attribute, I18n.t('errors.messages.password.contains_personal_info'))
        break
      end
    end
  end
end
