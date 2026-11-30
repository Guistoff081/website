class Post < ApplicationRecord
  has_rich_text :body

  validates :title, presence: true
  validates :slug, presence: true, uniqueness: true

  scope :published, -> { where.not(published_at: nil).where(published_at: ..Time.current) }
  scope :drafts, -> { where(published_at: nil).or(where("published_at > ?", Time.current)) }
  scope :recent, -> { order(published_at: :desc, id: :desc) }

  before_validation :generate_slug, if: -> { slug.blank? && title.present? }

  def published?
    published_at.present? && published_at <= Time.current
  end

  def draft?
    !published?
  end

  def tag_list
    tags.to_s.split(",").map(&:strip).reject(&:empty?)
  end

  private

  def generate_slug
    self.slug = title.parameterize
  end
end
