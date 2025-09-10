# frozen_string_literal: true

class BentoGridComponent < ViewComponent::Base
  renders_many :items, 'BentoItemComponent'

  class BentoItemComponent < ViewComponent::Base
    def initialize(columns: 1, rows: 1, classes: '')
      @columns = columns
      @rows = rows
      @classes = classes
    end

    def call
      content_tag(:div,
                  content,
                  class: "bento-item #{@classes}",
                  style: style_attributes)
    end

    private

    def style_attributes
      styles = []
      styles << "grid-column: span #{@columns}" if @columns > 1
      styles << "grid-row: span #{@rows}" if @rows > 1
      styles.join('; ')
    end
  end
end
