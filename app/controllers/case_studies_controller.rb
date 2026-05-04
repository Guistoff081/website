class CaseStudiesController < ApplicationController
  allow_unauthenticated_access

  def index
    @case_studies = CaseStudy.published.ordered
  end
end
