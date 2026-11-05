class Admin::BaseController < ApplicationController
  before_action :authenticate_credential!
  before_action :require_admin
end