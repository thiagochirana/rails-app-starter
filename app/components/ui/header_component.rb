# frozen_string_literal: true
class Ui::HeaderComponent < Component
  renders_one :title, ->(items) { Ui::Header::TitleComponent.new(items: items) }
  renders_one :actions, ->(&block) { Ui::Header::ActionsComponent.new(&block) }

  renders_one :subheader, lambda { |record_or_nil = nil, &block|
    record = record_or_nil || @record
    Ui::Header::SubheaderComponent.new(record: record, &block)
  }

  def initialize(record: nil)
    @record = record
  end

  erb_template <<~ERB
    <div class="space-y-2 mb-6">
      <div class="flex flex-col md:flex-row md:items-center md:justify-between gap-4">
        <div class="md:flex-1">
          <%= title %>
        </div>
        <div class="md:flex-1">
          <%= actions %>
        </div>
      </div>
      <%= subheader %>
    </div>
  ERB
end
