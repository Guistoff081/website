class ApplicationMailer < ActionMailer::Base
  default from: -> { Rails.configuration.action_mailer.default_options&.fetch(:from, nil) || "from@example.com" }
  layout "mailer"
end
