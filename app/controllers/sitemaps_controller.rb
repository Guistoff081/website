class SitemapsController < ApplicationController
  allow_unauthenticated_access

  def show
    @paths = [ root_path, about_path, resume_path, projects_path, contact_path, cases_path, posts_path ]
    @paths.concat [ root_path(locale: "pt-br"), about_path(locale: "pt-br"), resume_path(locale: "pt-br"), projects_path(locale: "pt-br"), contact_path(locale: "pt-br") ]
    @paths.concat CaseStudy.published.pluck(:slug).map { |slug| case_path(slug) }
    @paths.concat Post.published.pluck(:slug).map { |slug| post_path(slug) }
  end

  def robots
    render formats: :text
  end

  def llms
    expires_in 1.hour, public: true
    render formats: :text
  end
end
