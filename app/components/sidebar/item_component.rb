# frozen_string_literal: true

class Sidebar::ItemComponent < Component
  def initialize(title:, path:, icon: nil)
    @title = title
    @path = path
    @icon = icon
  end
end