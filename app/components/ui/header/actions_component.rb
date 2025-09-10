# frozen_string_literal: true

class Ui::Header::ActionsComponent < Component
  erb_template <<~ERB
    <div class="flex flex-col md:flex-row md:items-center gap-2 w-full">
      <%= content %>
    </div>
  ERB
end
