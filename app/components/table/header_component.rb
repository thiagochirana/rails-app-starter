class Table::HeaderComponent < Component
  erb_template <<~ERB
    <thead class="text-xs text-gray-700 uppercase bg-gray-200">
      <tr>
        <% columns.each do |col| %>
          <th scope="col" class="px-6 py-3">
            <%= col.to_s.humanize %>
          </th>
        <% end %>
        <th scope="col" class="px-6 py-3">
          Ações
        </th>
      </tr>
    </thead>
  ERB

  def initialize(*columns)
    @columns = columns
  end

  attr_reader :columns
end
