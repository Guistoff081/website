module Admin
  class PostsController < BaseController
    before_action :set_post, only: %i[edit update destroy]

    def index
      @posts = Post.order(created_at: :desc)
    end

    def new
      @post = Post.new
    end

    def create
      @post = Post.new(post_params)

      if @post.save
        respond_to do |format|
          format.turbo_stream do
            render turbo_stream: [
              turbo_stream.append("posts", partial: "admin/posts/post", locals: { post: @post }),
              turbo_stream.update("new_post", ""),
              turbo_stream.prepend("flash-messages", partial: "shared/flash", locals: { message: "Post created.", type: "notice" })
            ]
          end
          format.html { redirect_to admin_posts_path, notice: "Post created." }
        end
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @post.update(post_params)
        respond_to do |format|
          format.turbo_stream do
            render turbo_stream: [
              turbo_stream.replace(dom_id(@post), partial: "admin/posts/post", locals: { post: @post }),
              turbo_stream.prepend("flash-messages", partial: "shared/flash", locals: { message: "Post updated.", type: "notice" })
            ]
          end
          format.html { redirect_to admin_posts_path, notice: "Post updated." }
        end
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @post.destroy

      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: [
            turbo_stream.remove(dom_id(@post)),
            turbo_stream.prepend("flash-messages", partial: "shared/flash", locals: { message: "Post deleted.", type: "notice" })
          ]
        end
        format.html { redirect_to admin_posts_path, notice: "Post deleted.", status: :see_other }
      end
    end

    private

    def set_post
      @post = Post.find(params[:id])
    end

    def post_params
      params.expect(post: [ :title, :slug, :body, :tags, :published_at ])
    end
  end
end
