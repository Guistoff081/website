module ApplicationHelper
  ATLANTIS_URL = "https://atlantissoftwaresolutions.com.br".freeze

  def portfolio_url(path = request.path)
    "https://#{Rails.configuration.x.portfolio.canonical_host}#{path}"
  end

  def atlantis_url
    ATLANTIS_URL
  end

  def portfolio_language_paths
    return unless controller_name == "pages"

    route = action_name == "home" ? :root_path : :"#{action_name}_path"
    { en: public_send(route, locale: nil), "pt-BR": public_send(route, locale: "pt-br") }
  end

  def page_metadata(title, description, type: "website", path: request.path)
    content_for :title, "#{title} | Elisson Guímel"
    content_for :description, description
    content_for :social_type, type
    content_for :canonical, portfolio_url(path)
    nil
  end
end
