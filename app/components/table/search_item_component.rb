# frozen_string_literal: true

class Table::SearchItemComponent < Component
  erb_template <<~ERB
    <form method="get" action="<%= @path %>" class="mb-4" data-turbo="true">
      <div class="flex justify-end w-full">
        <div class="relative w-full max-w-sm">
          <input
            type="search"
            name="<%= @param %>"
            value="<%= @value %>"
            placeholder="<%= @placeholder %>"
            class="block p-2.5 w-full z-20 text-sm text-gray-900 rounded-s-lg border-slate-100 shadow-sm"
          />
          <button
            type="submit"
            class="absolute top-0 end-0 p-2.5 h-full text-sm font-medium text-white bg-cyan-800 rounded-e-lg border border-cyan-900 hover:bg-cyan-900 cursor-pointer transition"
          >
            <%= render_icon("magnifying-glass", css: "w-4 h-4 text-white") %>
          </button>
        </div>
      </div>
    </form>
  ERB

  def initialize(path:, param: :q, value: nil, placeholder: "Buscar...")
    @path = path
    @param = param
    @value = value
    @placeholder = placeholder
  end
end
