class HomeController < ApplicationController
before_filter :authenticate_user!
  def index
  	if current_user
  		redirect_to '/admin/domain'
  	end
  end
end
