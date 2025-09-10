# frozen_string_literal: true

module Ui
  class LinkWithIconComponent < Component
    def initialize(
      name = nil,
      url = "#",
      icon: nil,
      method: nil,
      target: nil,
      rel: nil,
      css: nil,
      label: nil,
      **options
    )
      @name = name
      @url = url
      @icon = icon
      @method = method
      @target = target
      @rel = rel
      @css = css
      @label = label
      @options = options
    end

    attr_reader :name, :url, :icon, :method, :target, :rel, :css, :label, :options

    def call
      color = icon&.dig(:color)
      link_class = css || color_class(color)

      html_options = {
        method: method,
        target: target,
        rel: rel,
        class: link_class,
        title: label,
        **options
      }.compact

      content_tag(:span, class: "inline-flex items-center gap-1") do
        elements = []
        elements << render_icon_with_fallback if icon.present?
        elements << (name || content)
        content_html = safe_join(elements)

        if method && ![:get, "get", nil, :edit, 'edit'].include?(method)
          button_to url, html_options.merge(form_class: "inline", form: { data: { turbo: false } }) do
            content_html
          end
        else
          link_to url, html_options.merge(data: { turbo: false } ) do
            content_html
          end
        end
      end
    end

    private

    def render_icon_with_fallback
      return unless icon[:name]

      color = icon[:color]
      final_class = icon[:css].presence || "w-4 h-4 #{color_class(color)} cursor-pointer"
      render_icon(icon[:name], css: final_class)
    end

    def color_class(color)
      return "" unless color

      case color.to_s
      when "red" then "text-red-500"
      when "green" then "text-green-500"
      when "blue" then "text-blue-500"
      when "orange" then "text-orange-500"
      when "gray", "grey" then "text-gray-500"
      else color.to_s
      end
    end
  end
end
