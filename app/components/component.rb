# frozen_string_literal: true

class Component < ViewComponent::Base
  include Heroicon::Engine.helpers
  include Pagy::Frontend

  def render_icon(icon, css: nil)
    return '' unless icon

    heroicon(icon, options: { class: css || 'w-4 h-4 shrink-0' })
  end
end
