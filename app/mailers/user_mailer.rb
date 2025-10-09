class UserMailer < ApplicationMailer
  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.user_mailer.notification_email.subject
  #
  def notification_email(recipient_email, subject, message)
    @message = message
    mail(to: recipient_email, subject: subject)
  end
end
