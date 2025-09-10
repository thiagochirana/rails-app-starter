# frozen_string_literal: true

class Sidebar::MenuComponent < Component
  renders_many :items, Sidebar::Menu::ItemComponent
  renders_many :submenus, Sidebar::Menu::SubmenuComponent

  def initialize(title:)
    @title = title
  end
end
