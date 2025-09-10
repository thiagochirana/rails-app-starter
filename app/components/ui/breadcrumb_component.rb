class Ui::BreadcrumbComponent < Component
  erb_template <<~ERB
    <nav class="flex items-center space-x-2 text-sm">
      <% @items.each_with_index do |item, index| %>
        <% unless item[:path] == nil %>
          <%= link_to item[:name], item[:path], class: "text-gray-500 hover:text-gray-700" %>
          <% if index < @items.size - 1 %>
            <span class="text-gray-400"> > </span>
          <% end %>
        <% else %>
          <span class="text-gray-400"> <%= item[:name] %> </span>
        <% end %>
      <% end %>
    </nav>
  ERB

  def initialize(items:)
    @items = items
  end
end