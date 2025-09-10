json.extract! company, :id, :name, :email, :telephone, :cnpj, :discarded_at, :created_at, :updated_at
json.url company_url(company, format: :json)
