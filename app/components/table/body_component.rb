class Table::BodyComponent < Component
  erb_template <<~ERB
    <tbody>
      <% @component.collection.each do |record| %>
        <%= render Table::RowComponent.new(record: record, table_component: @component) do |row| %>
          <%= @row_block.call(row) %>
        <% end %>
      <% end %>
    </tbody>
  ERB

  def initialize(component:, &block)
    @component = component
    @row_block = block
  end
end
