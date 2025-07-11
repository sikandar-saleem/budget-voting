class BudgetsController < ApplicationController
  before_action :require_login
  before_action :require_admin, except: [:index, :show]
  before_action :set_organization, only: [:index, :new, :create]
  before_action :set_budget, only: [:show, :edit, :update, :destroy]

  def index
    @budgets = @organization.budgets
    
    # Filter by year
    if params[:year].present?
      @budgets = @budgets.where(year: params[:year])
    end
    
    # Filter by status
    if params[:status].present?
      status_value = params[:status] == 'active'
      @budgets = @budgets.where(active: status_value)
    end
    
    # Filter by minimum amount
    if params[:min_amount].present?
      @budgets = @budgets.where('total_amount >= ?', params[:min_amount])
    end
    
    # Sort results
    if params[:sort_by].present?
      case params[:sort_by]
      when 'year_desc'
        @budgets = @budgets.order(year: :desc)
      when 'year_asc'
        @budgets = @budgets.order(year: :asc)
      when 'amount_desc'
        @budgets = @budgets.order(total_amount: :desc)
      when 'amount_asc'
        @budgets = @budgets.order(total_amount: :asc)
      when 'created_at'
        @budgets = @budgets.order(created_at: :desc)
      end
    else
      # Default sorting
      @budgets = @budgets.order(year: :desc)
    end
  end

  def show
  end

  def new
    @budget = @organization.budgets.build(year: Date.current.year)
  end

  def create
    @budget = @organization.budgets.build(budget_params)
    
    if @budget.save
      flash[:notice] = "Budget created successfully"
      redirect_to @budget
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @budget.update(budget_params)
      flash[:notice] = "Budget updated successfully"
      redirect_to @budget
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    organization = @budget.organization
    @budget.destroy
    flash[:notice] = "Budget deleted successfully"
    redirect_to organization_budgets_path(organization)
  end

  private
  
  def set_organization
    @organization = Organization.find(params[:organization_id])
  end
  
  def set_budget
    @budget = Budget.find(params[:id])
  end
  
  def budget_params
    params.require(:budget).permit(:total_amount, :year, :active)
  end
end
