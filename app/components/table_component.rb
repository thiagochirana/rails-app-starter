# frozen_string_literal: true

class TableComponent < Component
  renders_one :header, Table::HeaderComponent
  renders_one :search, ->(**args) { Table::SearchItemComponent.new(**args) }
  renders_one :actions
  renders_one :body, ->(&block) { Table::BodyComponent.new(component: self, &block) }

  def initialize(title, collection, pagination, url_helper: nil)
    @title = title || collection.class.name.capitalize.humanize
    @collection = collection
    @pagy = pagination
    @url_helper = url_helper || method(:url_for)
  end

  attr_reader :title, :collection, :pagy

  erb_template <<~ERB
    <div class="flex flex-col gap-2 md:flex-row md:justify-between mb-2">
      <div>
        <%== search if search && !@collection.empty? %>
      </div>
      <div class="flex justify-end items-center gap-x-4 self-end">
        <%== actions if actions %>
        <%= render Table::PaginationComponent.new(@pagy, url_helper: @url_helper) unless @collection.empty?%>
      </div>
    </div>

    <% if @collection.empty? %>
      <div class="text-center py-4 text-gray-500">
        Nenhum registro encontrado.
      </div>
    <% else %>
      <div class="relative overflow-x-auto shadow-md sm:rounded-lg" data-turbo="false">
        <table class="w-full text-sm text-left text-gray-500">
          <%= header %>
          <%= body %>
        </table>
      </div>
    <% end %>
  ERB
end
