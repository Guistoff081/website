class PagesController < ApplicationController
  allow_unauthenticated_access

  def home
    @case_studies = CaseStudy.published.ordered.limit(3)
  end

  def about
  end

  def resume
  end

  def contact
  end
end
