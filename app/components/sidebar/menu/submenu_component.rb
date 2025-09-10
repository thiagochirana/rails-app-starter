class Sidebar::Menu::SubmenuComponent < Component
  renders_many :items, Sidebar::Menu::ItemComponent

  def initialize(title:, icon: nil)
    @title = title
    @icon = icon
  end
end