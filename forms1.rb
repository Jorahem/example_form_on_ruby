
# if you have to create 
# app/models/user.rb
# class User < ApplicationRecord
#   validates :username, :email, :password, presence: true
# end



# second time you have to make 
# config/routes.rb
# resources :users, only: [:new, :create]


# app/controllers/users_controller.rb
# class UsersController < ApplicationController
#   def new
#     @user = User.new
#   end

#   def create
#     @user = User.new(user_params)

#     if @user.save
#       redirect_to new_user_path
#     else
#       render :new, status: :unprocessable_entity
#     end
#   end

#   private

#   def user_params
#     params.require(:user).permit(:username, :email, :password)
#   end
# end



<h2>Create User</h2>

<% if @user.errors.any? %>
  <ul>
    <% @user.errors.full_messages.each do |msg| %>
      <li><%= msg %></li>
    <% end %>
  </ul>
<% end %>

<%= form_with model: @user do |f| %>
  <div>
    <%= f.label :username, "Your username" %>
    <%= f.text_field :username %>
  </div>

  <div>
    <%= f.label :email %>
    <%= f.email_field :email, placeholder: "example@email.com" %>
  </div>

  <div>
    <%= f.label :password %>
    <%= f.password_field :password %>
  </div>

  <%= f.submit "Create Account" %>
<% end %>
