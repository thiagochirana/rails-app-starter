# frozen_string_literal: true

class Sidebar::Menu::ItemComponent < Component
  def initialize(title:, path:, icon: nil)
    @title = title
    @path = path
    @icon = icon
  end
end