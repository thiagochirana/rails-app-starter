module Ui
  class GridComponent < Component
    renders_many :columns

    def initialize(gap: 6)
      @gap = gap
    end

    def grid_classes
      "flex flex-wrap grid grid-cols-#{columns.count} gap-#{@gap} sm:gap-1"
    end

    erb_template <<~ERB
      <div class="<%= grid_classes %>">
        <% columns.each do |column| %>
          <dl class="space-y-4">
            <%= column %>
          </dl>
        <% end %>
      </div>
    ERB
  end
end
