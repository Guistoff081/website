require "test_helper"

class PublicPortfolioTest < ActionDispatch::IntegrationTest
  test "public pages have stable canonical URLs and the résumé has no broken download" do
    [ root_path, about_path, resume_path, projects_path, contact_path, cases_path, posts_path ].each do |path|
      get path
      assert_response :success
      assert_select "html[lang=en]"
      assert_select "nav a[aria-label=?][href=?]", "Guistoff081, Elisson Guímel, home", root_path
      assert_select "h1", count: 1
      assert_select "link[rel=canonical][href=?]", "https://guistoff081.dev#{path}"
    end

    get resume_path
    assert_select "a[href='/resume.pdf']", count: 0
    assert_select "link[rel=icon][href='/favicon-96.png'][sizes='96x96']", count: 1
    assert_select "link[rel=apple-touch-icon][href='/apple-touch-icon.png']", count: 1
    assert_select "meta[property='og:image'][content='https://guistoff081.dev/brand/social-en.png']", count: 1
    assert_select "meta[name='twitter:card'][content=summary_large_image]", count: 1
  end

  test "the résumé lists the full career and marks Atlantis engagements" do
    get resume_path
    assert_response :success
    [ "GuardCenter", "Atlantis Software Solutions", "RW Interactive", "Roadmapps", "CESAR", "ClassePay", "WTF Tecnologia", "Nobe", "CreditCorpBR" ].each do |company|
      assert_select "li.resume-role h3", text: /#{Regexp.escape(company)}/
    end
    assert_select "li.resume-role .badge", text: I18n.t("portfolio.resume.through_atlantis", locale: :en), minimum: 5

    get resume_path(locale: "pt-br")
    assert_response :success
    assert_select "li.resume-role .badge", text: I18n.t("portfolio.resume.through_atlantis", locale: :"pt-BR"), minimum: 5
  end

  test "the projects page groups work by organization in both languages" do
    get projects_path
    assert_response :success
    assert_select "h2", text: /Atlantis/
    assert_select "h2", text: /EcoQuantum/
    assert_select "h3", text: "SaberPay"
    assert_select "a[href='https://github.com/Guistoff081/versync']", minimum: 1
    assert_select "nav a[href=?]", projects_path

    get projects_path(locale: "pt-br")
    assert_response :success
    assert_select "html[lang='pt-BR']"
    assert_select "link[rel=canonical][href='https://guistoff081.dev/pt-br/projects']"
    assert_select "h3", text: "SaberPay"
  end

  test "published cases have a detail page and drafts are private" do
    get case_path(case_studies(:one).slug)
    assert_response :success
    assert_select "h1", case_studies(:one).title
    assert_select "meta[property='og:type'][content=article]"

    get case_path(case_studies(:two).slug)
    assert_response :not_found
  end

  test "articles support topic filters and omit drafts and scheduled posts" do
    Post.create!(title: "Scheduled piece", slug: "scheduled-piece", tags: "Rails", published_at: 1.day.from_now)
    Post.create!(title: "Other topic", slug: "other-topic", tags: "Rails API", published_at: 1.day.ago)

    get posts_path, params: { tag: "rails" }
    assert_response :success
    assert_select "a[href=?]", post_path(posts(:one).slug)
    assert_select "a[href=?]", post_path("other-topic"), count: 0
    assert_select "a[href=?]", post_path("scheduled-piece"), count: 0
    assert_select "a[href=?]", post_path(posts(:two).slug), count: 0

    get post_path(posts(:one).slug)
    assert_response :success
    assert_select "h1", posts(:one).title
    assert_select "meta[property='og:type'][content=article]"
    assert_select "script[type='application/ld+json']", count: 1 do |nodes|
      article = JSON.parse(nodes.first.content)
      assert_equal "BlogPosting", article.fetch("@type")
      assert_equal posts(:one).title, article.fetch("headline")
      assert_equal "Elisson Guímel", article.dig("author", "name")
    end

    [ posts(:two).slug, "scheduled-piece" ].each do |slug|
      get post_path(slug)
      assert_response :not_found
    end
  end

  test "the Brazilian Portuguese profile has localized copy and reciprocal alternate URLs" do
    get "/pt-br"
    assert_response :success
    assert_select "html[lang='pt-BR']"
    assert_select "nav a[aria-label=?][href=?]", "Guistoff081, Elisson Guímel, página inicial", "/pt-br"
    assert_select "h1", "Engenheiro de Software Sênior"
    assert_select "link[rel=canonical][href='https://guistoff081.dev/pt-br']"
    assert_select "link[rel=alternate][hreflang=en][href='https://guistoff081.dev/']"
    assert_select "meta[property='og:image'][content='https://guistoff081.dev/brand/social-pt-br.png']", count: 1
    assert_select "meta[property='og:locale'][content=pt_BR]", count: 1
    assert_select "meta[property='og:locale:alternate'][content=en_US]", count: 1
    assert_select "a[href='/pt-br/resume']", minimum: 1

    get "/pt-br/resume"
    assert_response :success
    assert_select "button", "Imprimir ou salvar em PDF"
    assert_select "link[rel=alternate][hreflang=en][href='https://guistoff081.dev/resume']"
    assert_select "a[hreflang=en][href='/resume'][aria-label=English]"
    assert_select ".lang-toggle [aria-current=true][lang='pt-BR']", count: 1

    get resume_path
    assert_select "link[rel=alternate][hreflang='pt-BR'][href='https://guistoff081.dev/pt-br/resume']"

    get about_path(locale: "pt-br")
    assert_select "title", "Sobre | Elisson Guímel"
    assert_select "script[type='application/ld+json']", count: 1 do |nodes|
      profile = JSON.parse(nodes.first.content)
      assert_equal "ProfilePage", profile.fetch("@type")
      assert_equal "Person", profile.dig("mainEntity", "@type")
      assert_equal "https://guistoff081.dev/about#person", profile.dig("mainEntity", "@id")
      assert_equal "Engenheiro de Software Sênior", profile.dig("mainEntity", "jobTitle")
      assert_includes profile.dig("mainEntity", "knowsAbout"), "Ruby on Rails"
      assert_equal "https://atlantissoftwaresolutions.com.br/#organization", profile.dig("mainEntity", "affiliation", "@id")
      assert_equal "https://guistoff081.dev/pt-br/about", profile.fetch("url")
    end
    assert_select "a[href='/pt-br/resume']", text: "Currículo"
    assert_select "a[href='/pt-br/contact']", text: I18n.t("portfolio.home.cta_contact", locale: :"pt-BR")
  end

  test "llms.txt directs readers to the public profile and work" do
    host! "alternate.example.com"

    get "/llms.txt"
    assert_response :success
    assert_equal "text/plain", response.media_type
    assert_match(/\bmax-age=3600\b/, response.headers.fetch("Cache-Control"))
    assert_match "https://guistoff081.dev/pt-br/about", response.body
    assert_match "https://guistoff081.dev/cases", response.body
    assert_match "https://guistoff081.dev/contact", response.body
  end

  test "the about page names the co-founder as the author's wife" do
    profile = "a[href='https://www.linkedin.com/in/ana-carolina-torchia/']"

    get about_path
    assert_match "co-founded Atlantis with my wife, <a", response.body
    assert_select profile, "Ana Carolina Torchia"

    get about_path(locale: "pt-br")
    assert_match "Fundei a Atlantis com minha esposa, <a", response.body
    assert_select profile, "Ana Carolina Torchia"
  end

  test "the writing archive paginates only published records" do
    11.times do |index|
      Post.create!(title: "Test article #{index}", slug: "test-article-#{index}", published_at: index.hours.ago)
    end

    get posts_path
    assert_response :success
    assert_select "a[href='/posts?page=2']", text: "Next page"
    assert_select "a[href=?]", post_path(posts(:one).slug), count: 0

    get posts_path, params: { page: 2 }
    assert_response :success
    assert_select "a[href=?]", post_path(posts(:one).slug)
    assert_select "a[href='/posts']", text: "Previous page"
  end

  test "robots advertises the configured sitemap" do
    get robots_path
    assert_response :success
    assert_equal "text/plain", response.media_type
    assert_includes response.body, "Sitemap: https://guistoff081.dev/sitemap.xml"
    assert_includes response.body, "Disallow: /admin/"
  end

  test "sitemap includes only public URLs and ignores the request host" do
    host! "other.example"
    get sitemap_path
    assert_response :success
    assert_equal "application/xml", response.media_type

    document = Nokogiri::XML(response.body)
    urls = document.xpath("//s:loc", s: "http://www.sitemaps.org/schemas/sitemap/0.9").map(&:text)
    assert_includes urls, "https://guistoff081.dev#{case_path(case_studies(:one).slug)}"
    assert_includes urls, "https://guistoff081.dev#{post_path(posts(:one).slug)}"
    assert_includes urls, "https://guistoff081.dev/projects"
    assert_includes urls, "https://guistoff081.dev/pt-br/projects"
    assert_not_includes urls, "https://guistoff081.dev#{case_path(case_studies(:two).slug)}"
    assert_not_includes urls, "https://guistoff081.dev#{post_path(posts(:two).slug)}"
    assert urls.all? { |url| url.start_with?("https://guistoff081.dev/") }
  end

  test "the contact page and footer offer WhatsApp with a localized greeting" do
    get contact_path
    assert_select "main a[href=?]", "https://wa.me/5581985724594?text=Hi%20Elisson%2C%20I%20found%20your%20portfolio%20and%20would%20like%20to%20talk.", text: "WhatsApp"
    assert_select "footer a[href^='https://wa.me/5581985724594']", text: "WhatsApp"

    get contact_path(locale: "pt-br")
    assert_select "main a[href^='https://wa.me/5581985724594?text=Ol%C3%A1']", text: "WhatsApp"
  end
end
