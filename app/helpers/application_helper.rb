module ApplicationHelper
  ATLANTIS_URL = "https://atlantissoftwaresolutions.com.br".freeze
  PORTFOLIO_CORE_TOOLS = [ "Ruby on Rails", "TypeScript", "React", "PostgreSQL", "AWS", "Docker" ].freeze

  def portfolio_url(path = request.path)
    "https://#{Rails.configuration.x.portfolio.canonical_host}#{path}"
  end

  def atlantis_url
    ATLANTIS_URL
  end

  WHATSAPP_NUMBER = "5581985724594".freeze

  # WhatsApp chat with a greeting in the current language.
  def whatsapp_url
    "https://wa.me/#{WHATSAPP_NUMBER}?text=#{ERB::Util.url_encode(t("portfolio.contact.whatsapp_message"))}"
  end

  # Ana Carolina Torchia's LinkedIn profile, which turns
  # her name on the About page into a link; nil renders plain text.
  ANA_CAROLINA_PROFILE_URL = "https://www.linkedin.com/in/ana-carolina-torchia/".freeze

  def ana_carolina_name
    name = "Ana Carolina Torchia"
    return name unless ANA_CAROLINA_PROFILE_URL

    link_to name, ANA_CAROLINA_PROFILE_URL, class: "link link-primary", target: "_blank", rel: "noopener"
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

  def portfolio_social_image_url
    language = I18n.locale == :"pt-BR" ? "pt-br" : "en"
    portfolio_url("/brand/social-#{language}.png")
  end

  def portfolio_core_tools
    PORTFOLIO_CORE_TOOLS
  end

  def portfolio_author
    profile_url = portfolio_url(about_path(locale: nil))
    {
      "@type" => "Person",
      "@id" => "#{profile_url}#person",
      "name" => "Elisson Guímel",
      "url" => profile_url,
      "sameAs" => [ "https://www.linkedin.com/in/elisson-g/", "https://github.com/Guistoff081" ]
    }
  end

  def portfolio_profile
    portfolio_author.merge(
      "alternateName" => "Guistoff081",
      "description" => t("portfolio.about.intro"),
      "jobTitle" => t("portfolio.home.title"),
      "knowsAbout" => portfolio_core_tools,
      "affiliation" => {
        "@type" => "Organization",
        "@id" => "#{atlantis_url}/#organization",
        "name" => "Atlantis Software Solutions",
        "url" => "#{atlantis_url}/"
      }
    )
  end

  def portfolio_structured_data(type, **properties)
    data = { "@context" => "https://schema.org", "@type" => type, **properties }
    content_for :structured_data, tag.script(ERB::Util.json_escape(data.to_json).html_safe, type: "application/ld+json")
    nil
  end
end
