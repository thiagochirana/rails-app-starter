# frozen_string_literal: true

class Table::PaginationComponent < Component
  erb_template <<~ERB
      <div class="flex justify-end mb-4">
        <nav class="inline-flex items-center gap-1 rounded-md shadow-sm border border-slate-100 bg-white p-1 text-sm text-gray-700">
          <%== previous_link %>
          <%== page_links %>
          <%== next_link %>
        </nav>
      </div>
  ERB

  def initialize(pagy, url_helper:)
    @pagy = pagy
    @url_helper = url_helper
  end

  attr_reader :pagy, :url_helper
  delegate :request, to: :view_context

  def page_links
    @pagy.series.map do |item|
      case item
      when Integer
        link_to item, @url_helper.call(request.params.merge(@pagy.vars[:page_param] => item)),
          class: "px-2 py-1 rounded hover:bg-slate-100 #{'bg-slate-200 font-semibold' if item == @pagy.page}"
      when String
        content_tag(:span, item, class: "px-2 py-1 text-gray-400")
      end
    end.join.html_safe
  end

  def previous_link
    return disabled_button("«") unless @pagy.prev
    link_to "«", @url_helper.call(request.params.merge(@pagy.vars[:page_param] => @pagy.prev)),
      class: "px-2 py-1 rounded hover:bg-slate-100"
  end

  def next_link
    return disabled_button("»") unless @pagy.next
    link_to "»", @url_helper.call(request.params.merge(@pagy.vars[:page_param] => @pagy.next)),
      class: "px-2 py-1 rounded hover:bg-slate-100"
  end


  private

  def disabled_button(content)
    content_tag(:span, content, class: "px-2 py-1 text-gray-300")
  end

  def pagy_url_for(page)
    @pagy.vars[:page_param].to_s + "=" + page.to_s
  end
end
