class MainFormBuilder < ActionView::Helpers::FormBuilder
  def initialize(object_name, object, template, options)
    options[:html] ||= {}
    options[:html][:data] ||= {}
    options[:html][:data][:controller] = 'main-form'
    super
  end

  def text_field(method, options = {})
    apply_input_classes(method, options)
    super
  end

  def cnpj_field(method, options = {})
    options[:class] ||= ''
    options[:data] ||= {}
    options[:data][:main_form_target] = 'cnpjInput'

    text_field(method, options)
  end

  def text_area(method, options = {})
    apply_input_classes(method, options)
    super
  end

  def email_field(method, options = {})
    options[:data] ||= {}
    options[:data][:main_form_target] = 'emailInput'
    text_field(method, options)
  end

  def password_field(method, options = {})
    apply_input_classes(method, options)

    options[:class] += ' pr-10'
    options[:data] ||= {}
    options[:data][:password_toggle_target] = 'input'

    @template.content_tag(:div, class: 'relative', data: { controller: 'password-toggle' }) do
      super(method, options) +
        @template.content_tag(:button, type: 'button', data: { action: 'password-toggle#toggle' },
                                       class: 'absolute inset-y-0 right-0 px-3 flex items-center justify-center') do
          @template.safe_join([
                                @template.inline_svg('icons/eye.svg', class: 'size-5 text-gray-500',
                                                                      data: { password_toggle_target: 'iconOpen' }),
                                @template.inline_svg('icons/no-eye.svg', class: 'size-5 text-gray-500 hidden',
                                                                         data: { password_toggle_target: 'iconClosed' })
                              ])
        end
    end
  end

  def datetime_field(method, options = {})
    apply_input_classes(method, options)
    super
  end

  def telephone_field(method, options = {})
    options[:class] ||= ''
    options[:data] ||= {}
    options[:data][:main_form_target] = 'phoneInput'

    apply_input_classes(method, options)
    super
  end

  def select_field(method, collection, value_method = :id, text_method = :name, options = {}, html_options = {})
    apply_input_classes(method, html_options)

    @template.select(
      @object_name,
      method,
      collection.map do |item|
        if item.respond_to?(value_method) && item.respond_to?(text_method)
          [item.send(text_method), item.send(value_method)]
        else
          item
        end
      end,
      options,
      html_options
    )
  end

  def date_field(method, options = {})
    apply_input_classes(method, options)
    super
  end

  def label(method, text = nil, options = {}, &)
    options[:class] ||= 'block text-sm font-medium leading-6 text-slate-700'
    super
  end

  def submit(value = nil, options = {})
    options[:class] ||= 'btn primary'
    super
  end

  def toggle_field(method, options = {}, html_options = {})
    html_options[:class] ||= 'sr-only peer'
    options[:class] ||= 'inline-flex items-center cursor-pointer'

    @template.content_tag(:label, class: options[:class]) do
      @template.check_box(@object_name, method, html_options) +
        @template.content_tag(:div, '',
                              class: "relative w-11 h-6 bg-slate-300 peer-focus:outline-none peer-focus:ring-4 peer-focus:ring-slate-700 rounded-full peer peer-checked:after:translate-x-full rtl:peer-checked:after:-translate-x-full peer-checked:after:border-white after:content-[''] after:absolute after:top-[2px] after:start-[2px] after:bg-white after:border-slate-400 after:border after:rounded-full after:h-5 after:w-5 after:transition-all peer-checked:bg-slate-700")
    end
  end

  def number_field(method, options = {})
    apply_input_classes(method, options)
    super
  end

  def money_field(method, options = {})
    options[:class] ||= 'pl-2'
    options[:data] ||= {}
    options[:data][:main_form_target] = 'moneyInput'
    apply_input_classes(method, options)
    @template.content_tag(:div, class: 'relative') do
      @template.content_tag(:span, 'R$', class: 'absolute inset-y-0 left-0 flex items-center pl-3 text-gray-500') +
        text_field(method, options.merge(class: "#{options[:class]} pl-10"))
    end
  end

  def check_box(method, options = {}, checked_value = '1', unchecked_value = '0')
    options[:class] ||= 'h-4 w-4 rounded border-gray-300 text-slate-600 focus:ring-slate-700'
    @template.content_tag(:div, class: 'flex items-center space-x-2') do
      super(method, options, checked_value, unchecked_value) +
        @template.content_tag(:span, options[:label], class: 'text-sm font-medium text-gray-700')
    end
  end

  private

  def apply_input_classes(method, options)
    base = 'block w-full rounded-md border-0 py-1.5 text-gray-900 shadow-sm ring-1 ring-inset transition-all duration-150 sm:text-sm sm:leading-6 pl-4'
    default = 'ring-slate-300 placeholder:text-slate-400 focus:ring-2 focus:ring-inset focus:ring-slate-700 text-slate-700 focus:outline-none'
    options[:class] = [options[:class], base, default].compact.join(' ')
    options
  end
end
