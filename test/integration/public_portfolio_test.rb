require "test_helper"

class PublicPortfolioTest < ActionDispatch::IntegrationTest
  test "public pages have stable canonical URLs and the résumé has no broken download" do
    [ root_path, about_path, resume_path, contact_path, cases_path, posts_path ].each do |path|
      get path
      assert_response :success
      assert_select "html[lang=en]"
      assert_select "nav a[aria-label=?][href=?]", "Guistoff081, Elisson Guímel, home", root_path
      assert_select "h1", count: 1
      assert_select "link[rel=canonical][href=?]", "https://guistoff081.dev#{path}"
    end

    get resume_path
    assert_select "a[href='/resume.pdf']", count: 0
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
    assert_select "a[href='/pt-br/resume']", minimum: 1

    get "/pt-br/resume"
    assert_response :success
    assert_select "button", "Imprimir ou salvar em PDF"
    assert_select "link[rel=alternate][hreflang=en][href='https://guistoff081.dev/resume']"
    assert_select "a[hreflang=en][href='/resume']", text: "English"

    get resume_path
    assert_select "link[rel=alternate][hreflang='pt-BR'][href='https://guistoff081.dev/pt-br/resume']"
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
    assert_not_includes urls, "https://guistoff081.dev#{case_path(case_studies(:two).slug)}"
    assert_not_includes urls, "https://guistoff081.dev#{post_path(posts(:two).slug)}"
    assert urls.all? { |url| url.start_with?("https://guistoff081.dev/") }
  end
end
