# frozen_string_literal: true

class Ui::Header::SubheaderComponent < Component
  erb_template <<~ERB
    <!-- Subreader component -->
    <div class="my-6">
      <%= render Ui::RecordErrorComponent.new(@record) %>
      <%= render Ui::FlashAlertsComponent.new %>
    </div>
    <div class="text-sm text-gray-600">
      <%= content if content %>
    </div>
    <!-- End Subreader component -->
  ERB

  def initialize(record: nil)
    @record = record
  end
end
