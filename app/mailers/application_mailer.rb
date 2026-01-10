class ApplicationMailer < ActionMailer::Base
  default from: "no-reply@hiringapp.com"

  def applied(application)
    @application = application
    mail(to: application.user.email, subject: "Application Received")
  end
end
