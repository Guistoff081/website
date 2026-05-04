class CreateCaseStudies < ActiveRecord::Migration[8.1]
  def change
    create_table :case_studies do |t|
      t.string :title, null: false
      t.string :slug, null: false
      t.text :description
      t.string :tags
      t.integer :position, default: 0
      t.boolean :published, default: false

      t.timestamps
    end

    add_index :case_studies, :slug, unique: true
  end
end
