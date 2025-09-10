# frozen_string_literal: true

class Sidebar::MainComponent < Component
  renders_many :items, Sidebar::ItemComponent
  renders_many :menus, Sidebar::MenuComponent
end
