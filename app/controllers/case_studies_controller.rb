class CaseStudiesController < ApplicationController
  allow_unauthenticated_access

  def index
    @case_studies = CaseStudy.published.ordered
  end

  def show
    @case_study = CaseStudy.published.with_rich_text_body.find_by!(slug: params[:slug])
  end
end
