class PostsController < ApplicationController
  allow_unauthenticated_access

  PAGE_SIZE = 10

  def index
    @tag = params[:tag].to_s.strip.presence
    @page = [ Integer(params[:page], exception: false) || 1, 1 ].max
    published = Post.published.recent
    tag_values = published.reorder(nil).distinct.pluck(:tags).compact
    @tags = tag_values.flat_map { |tags| tags.split(",").map(&:strip) }.reject(&:empty?).uniq(&:downcase).sort_by(&:downcase)

    if @tag
      matching_tags = tag_values.select do |tags|
        tags.split(",").any? { |tag| tag.strip.casecmp?(@tag) }
      end
      published = published.where(tags: matching_tags)
    end

    @page_count = published.count.ceildiv(PAGE_SIZE)
    @page = [ @page, [ @page_count, 1 ].max ].min
    @posts = published.limit(PAGE_SIZE).offset((@page - 1) * PAGE_SIZE)
  end

  def show
    @post = Post.published.with_rich_text_body.find_by!(slug: params[:slug])
  end
end
