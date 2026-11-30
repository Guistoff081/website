class CaseStudy < ApplicationRecord
  has_rich_text :body

  validates :title, presence: true
  validates :slug, presence: true, uniqueness: true

  scope :published, -> { where(published: true) }
  scope :ordered, -> { order(position: :asc) }

  before_validation :generate_slug, if: -> { slug.blank? && title.present? }

  def tag_list
    tags.to_s.split(",").map(&:strip).reject(&:empty?)
  end

  private

  def generate_slug
    self.slug = title.parameterize
  end
end
