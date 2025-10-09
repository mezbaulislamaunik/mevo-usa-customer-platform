class ClientApi::User::UsersController < ApplicationController
  def send_confirmation_email
    UserMailer.notification_email(
      'aunikislam172@gmail.com',
      'Test email',
      'This is a test email from Rails application.'
    ).deliver_now
    render json: { message: 'Email sent successfully' }, status: :ok
  end
end

