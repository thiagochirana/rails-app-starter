class Table::RowComponent < Component
  erb_template <<~ERB
    <tr class="even:bg-gray-50 odd:bg-white hover:bg-gray-100 transition-colors" id="row-<%= dom_id_prefix %>-<%= index %>">
      <%= safe_join(cells) %>
      <td class="px-6 py-4">
        <%= actions %>
      </td>
    </tr>
  ERB

  renders_many :cells, ->(attribute, &block) {
    Table::CellComponent.new(attribute, @record, &block)
  }
  renders_one :actions, Table::ActionsComponent

  def initialize(record:, table_component:)
    @record = record
    @table_component = table_component
    @index = record&.id || 0
  end

  def dom_id_prefix
    table_component.title.to_s.parameterize.presence || "unknown"
  end

  attr_reader :index, :record, :table_component
end
