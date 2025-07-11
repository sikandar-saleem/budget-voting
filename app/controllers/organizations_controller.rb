class OrganizationsController < ApplicationController
  before_action :require_login
  before_action :require_admin, only: [:new, :create, :edit, :update, :destroy]
  before_action :set_organization, only: [:show, :edit, :update, :destroy, :create_default_phases]

  def index
    @organizations = Organization.all
  end

  def show
    @categories = @organization.categories
    @active_budget = @organization.active_budget
    @active_phase = @organization.active_phase
    @voting_phases = @organization.voting_phases.ordered
  end

  def new
    @organization = Organization.new
  end

  def create
    @organization = Organization.new(organization_params)
    
    if @organization.save
      flash[:notice] = "Organization created successfully"
      redirect_to @organization
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @organization.update(organization_params)
      flash[:notice] = "Organization updated successfully"
      redirect_to @organization
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @organization.destroy
    flash[:notice] = "Organization deleted successfully"
    redirect_to organizations_path
  end
  
  def create_default_phases
    if @organization.create_default_phases!
      flash[:notice] = "Default voting phases created successfully"
    else
      flash[:alert] = "Failed to create default phases: #{@organization.errors.full_messages.to_sentence}"
    end
    
    redirect_to @organization
  end

  private
  
  def set_organization
    @organization = Organization.find(params[:id])
  end
  
  def organization_params
    params.require(:organization).permit(:name, :description)
  end
end
