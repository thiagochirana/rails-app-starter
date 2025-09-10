class Table::ActionsComponent < Component
  erb_template <<~ERB
    <div class="flex space-x-2">
      <%= content %>
    </div>
  ERB
end
