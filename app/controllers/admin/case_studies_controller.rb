module Admin
  class CaseStudiesController < BaseController
    before_action :set_case_study, only: %i[edit update destroy]

    def index
      @case_studies = CaseStudy.ordered
    end

    def new
      @case_study = CaseStudy.new
    end

    def create
      @case_study = CaseStudy.new(case_study_params)

      if @case_study.save
        respond_to do |format|
          format.turbo_stream do
            render turbo_stream: [
              turbo_stream.append("case_studies", partial: "admin/case_studies/case_study", locals: { case_study: @case_study }),
              turbo_stream.update("new_case_study", ""),
              turbo_stream.prepend("flash-messages", partial: "shared/flash", locals: { message: "Case study created.", type: "notice" })
            ]
          end
          format.html { redirect_to admin_case_studies_path, notice: "Case study created." }
        end
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @case_study.update(case_study_params)
        respond_to do |format|
          format.turbo_stream do
            render turbo_stream: [
              turbo_stream.replace(dom_id(@case_study), partial: "admin/case_studies/case_study", locals: { case_study: @case_study }),
              turbo_stream.prepend("flash-messages", partial: "shared/flash", locals: { message: "Case study updated.", type: "notice" })
            ]
          end
          format.html { redirect_to admin_case_studies_path, notice: "Case study updated." }
        end
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @case_study.destroy

      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: [
            turbo_stream.remove(dom_id(@case_study)),
            turbo_stream.prepend("flash-messages", partial: "shared/flash", locals: { message: "Case study deleted.", type: "notice" })
          ]
        end
        format.html { redirect_to admin_case_studies_path, notice: "Case study deleted.", status: :see_other }
      end
    end

    private

    def set_case_study
      @case_study = CaseStudy.find(params[:id])
    end

    def case_study_params
      params.expect(case_study: [ :title, :slug, :description, :body, :tags, :position, :published ])
    end
  end
end
