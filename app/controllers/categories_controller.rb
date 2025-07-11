class CategoriesController < ApplicationController
  before_action :require_login
  before_action :require_admin, only: [:new, :create, :edit, :update, :destroy]
  before_action :set_organization, only: [:index, :new, :create]
  before_action :set_category, only: [:show, :edit, :update, :destroy]

  def index
    @categories = @organization.categories.includes(:impact_assessment)
    
    # Filter by impact metrics if params are provided
    if params[:min_sustainability].present?
      @categories = @categories.joins(:impact_assessment).where("impact_assessments.sustainability_rating >= ?", params[:min_sustainability])
    end
    
    if params[:min_people_impacted].present?
      @categories = @categories.joins(:impact_assessment).where("impact_assessments.people_impacted >= ?", params[:min_people_impacted])
    end
    
    if params[:max_implementation_duration].present?
      @categories = @categories.joins(:impact_assessment).where("impact_assessments.implementation_duration <= ?", params[:max_implementation_duration])
    end
    
    if params[:min_cost_efficiency].present?
      @categories = @categories.joins(:impact_assessment).where("impact_assessments.cost_efficiency_rating >= ?", params[:min_cost_efficiency])
    end
    
    # Sort by impact metrics if requested
    if params[:sort_by].present?
      case params[:sort_by]
      when 'sustainability'
        @categories = @categories.joins(:impact_assessment).order("impact_assessments.sustainability_rating DESC NULLS LAST")
      when 'people_impacted'
        @categories = @categories.joins(:impact_assessment).order("impact_assessments.people_impacted DESC NULLS LAST")
      when 'implementation_duration'
        @categories = @categories.joins(:impact_assessment).order("impact_assessments.implementation_duration ASC NULLS LAST")
      when 'cost_efficiency'
        @categories = @categories.joins(:impact_assessment).order("impact_assessments.cost_efficiency_rating DESC NULLS LAST")
      end
    end
  end

  def show
    @budget_limit = @category.budget_limit
    @votes = @category.votes.includes(:user)
    @percentage = @category.percentage_of_total
  end

  def new
    @category = @organization.categories.build
  end

  def create
    @category = @organization.categories.build(category_params)
    
    if @category.save
      flash[:notice] = "Category created successfully"
      redirect_to @category
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @category.update(category_params)
      flash[:notice] = "Category updated successfully"
      redirect_to @category
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    organization = @category.organization
    @category.destroy
    flash[:notice] = "Category deleted successfully"
    redirect_to organization_categories_path(organization)
  end

  private
  
  def set_organization
    @organization = Organization.find(params[:organization_id])
  end
  
  def set_category
    @category = Category.find(params[:id])
  end
  
  def category_params
    params.require(:category).permit(:name, :description)
  end
end
