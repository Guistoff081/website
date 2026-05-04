module Admin
  class DashboardController < BaseController
    def index
    end

    def stats
      @case_studies_count = CaseStudy.count
      @posts_count = Post.count
      @drafts_count = Post.drafts.count
    end
  end
end
