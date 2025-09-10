class Table::CellComponent < Component
  erb_template <<~ERB
    <td class="px-6 py-4">
      <% if content.present? %>
        <%= content %>
      <% else %>
        <%= display_formatted_value %>
      <% end %>
    </td>
  ERB

  def initialize(attribute, record, &block)
    @attribute = attribute
    @record = record
    super(&block)
  end

  def value
    keys = @attribute.to_s.split('.')
    keys.reduce(@record) do |obj, method|
      obj.respond_to?(method) ? obj.public_send(method) : nil
    end
  end

  def display_formatted_value
    case value
    when Money
      value.format
    when true, false
      helpers.bool_badge(value).html_safe
    else
      value.presence || "-"
    end
  end
end
