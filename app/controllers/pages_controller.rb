class PagesController < ApplicationController
  allow_unauthenticated_access
  around_action :use_page_locale

  def home
    @case_studies = CaseStudy.published.ordered.limit(3)
    @posts = Post.published.recent.limit(3)
  end

  def about
  end

  def resume
  end

  def contact
  end

  def projects
  end

  private
    def use_page_locale(&action)
      I18n.with_locale(params[:locale] == "pt-br" ? :"pt-BR" : :en, &action)
    end
end
