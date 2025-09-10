# frozen_string_literal: true

class Ui::Header::TitleComponent < Component
  erb_template <<~ERB
    <h1 class="text-2xl font-bold text-gray-900 md:truncate md:text-4xl md:tracking-tight">
      <nav class="flex items-center space-x-2">
        <% @items.each_with_index do |item, index| %>
          <% unless item[:path] == nil %>
            <%= link_to item[:name], item[:path], class: 'underline hover:text-blue-400 transition' %>
            <% if index < @items.size - 1 %>
              <span class="text-gray-500 text-sm"> > </span>
            <% end %>
          <% else %>
            <span class=""> <%= item[:name] %> </span>
          <% end %>
        <% end %>
      </nav>
    </h1>
  ERB

  def initialize(items: nil)
    @items = items
  end
end
