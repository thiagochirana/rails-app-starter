# frozen_string_literal: true

class Ui::RecordErrorComponent < Component
  erb_template <<~ERB
    <% if @record&.errors&.any? %>
      <div id="error_explanation" class="bg-red-100 text-red-700 px-4 py-3 rounded-md mt-4 text-sm">
        <div class="flex items-start gap-2 mb-2">
          <%= render_icon("exclamation-triangle") %>
          <h2 class="font-semibold">
            <%= pluralize(@record.errors.count, "erro") %> precisam ser corrigidos:
          </h2>
        </div>

        <ul class="list-disc list-inside space-y-1 text-xs text-red-700 ml-1">
          <% @record.errors.each do |error| %>
            <li><%= error.full_message %></li>
          <% end %>
        </ul>
      </div>
    <% end %>
  ERB

  def initialize(record)
    @record = record
  end
end
