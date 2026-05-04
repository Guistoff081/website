class AdminResourceGenerator < Rails::Generators::NamedBase
  source_root File.expand_path("templates", __dir__)

  argument :attributes, type: :array, default: [], banner: "field:type field:type"

  class_option :skip_migration, type: :boolean, default: false, desc: "Skip migration generation"
  class_option :skip_model, type: :boolean, default: false, desc: "Skip model generation"
  class_option :skip_tests, type: :boolean, default: false, desc: "Skip fixture generation"

  def create_migration
    return if options[:skip_migration]

    migration_template "migration.rb.tt", "db/migrate/create_#{table_name}.rb"
  end

  def create_model
    return if options[:skip_model]

    template "model.rb.tt", "app/models/#{singular_name}.rb"
  end

  def create_controller
    template "controller.rb.tt", "app/controllers/admin/#{plural_name}_controller.rb"
  end

  def create_views
    directory = "app/views/admin/#{plural_name}"

    template "index.html.erb.tt", "#{directory}/index.html.erb"
    template "new.html.erb.tt", "#{directory}/new.html.erb"
    template "edit.html.erb.tt", "#{directory}/edit.html.erb"
    template "_form.html.erb.tt", "#{directory}/_form.html.erb"
    template "_resource.html.erb.tt", "#{directory}/_#{singular_name}.html.erb"
  end

  def create_fixture
    return if options[:skip_tests]

    template "fixture.yml.tt", "test/fixtures/#{plural_name}.yml"
  end

  def print_instructions
    say ""
    say "Admin resource '#{class_name}' generated!", :green
    say ""
    say "Add to config/routes.rb inside the admin namespace:", :yellow
    say "  resources :#{plural_name}"
    say ""
    say "Add sidebar link in app/views/layouts/admin.html.erb:", :yellow
    say "  <%= link_to admin_#{plural_name}_path, class: \"...\" do %>"
    say "    #{human_name.pluralize}"
    say "  <% end %>"
    say ""
  end

  private

  def parsed_attributes
    @parsed_attributes ||= attributes.map do |attr|
      name, type = attr.split(":")
      type ||= "string"
      OpenStruct.new(name: name, type: type)
    end
  end

  def regular_attributes
    parsed_attributes.reject { |a| a.type == "rich_text" }
  end

  def rich_text_attributes
    parsed_attributes.select { |a| a.type == "rich_text" }
  end

  def migration_attributes
    regular_attributes
  end

  def strong_param_fields
    fields = [ :title, :slug ]
    parsed_attributes.each { |a| fields << a.name.to_sym }
    fields
  end

  def table_columns
    regular_attributes.reject { |a| a.name == "title" || a.name == "slug" }
  end

  def migration_number
    Time.now.utc.strftime("%Y%m%d%H%M%S")
  end

  def field_helper(attr)
    case attr.type
    when "text" then "text_area"
    when "integer" then "number_field"
    when "boolean" then "check_box"
    when "datetime" then "datetime_local_field"
    else "text_field"
    end
  end

  def field_class(attr)
    case attr.type
    when "text" then "textarea textarea-bordered w-full"
    when "boolean" then "toggle toggle-primary"
    else "input input-bordered w-full"
    end
  end

  def migration_type(attr)
    case attr.type
    when "text" then "text"
    when "integer" then "integer"
    when "boolean" then "boolean"
    when "datetime" then "datetime"
    else "string"
    end
  end
end
