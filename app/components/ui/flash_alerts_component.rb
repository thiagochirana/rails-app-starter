# frozen_string_literal: true

class Ui::FlashAlertsComponent < Component
  erb_template <<~ERB
    <% if flash[:notice].present? %>
      <div id="notice" class="bg-green-100 text-green-700 px-4 py-3 rounded-md mt-4 text-sm">
        <div class="flex items-start gap-2">
          <%= render_icon("check-circle") %>
          <p class="font-medium"><%= flash[:notice] %></p>
        </div>
      </div>
    <% end %>

    <% if flash[:alert].present? %>
      <div id="alert" class="bg-red-100 text-red-700 px-4 py-3 rounded-md mt-4 text-sm">
        <div class="flex items-start gap-2">
          <%= render_icon("x-circle") %>
          <div class="font-medium space-y-1">
            <% if flash[:alert].is_a?(Array) %>
              <ul class="list-disc list-inside text-sm">
                <% flash[:alert].each do |message| %>
                  <li><%= message %></li>
                <% end %>
              </ul>
            <% else %>
              <p><%= flash[:alert] %></p>
            <% end %>
          </div>
        </div>
      </div>
    <% end %>
  ERB
end
