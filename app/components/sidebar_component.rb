# frozen_string_literal: true

class SidebarComponent < Component
  def render?
    helpers.authenticated?
  end
end
