class BudgetLimitsController < ApplicationController
  before_action :require_login
  before_action :require_admin
  before_action :set_category, only: [:new, :create]
  before_action :set_budget_limit, only: [:edit, :update]

  def new
    @budget_limit = @category.build_budget_limit
  end

  def create
    @budget_limit = @category.build_budget_limit(budget_limit_params)
    
    if @budget_limit.save
      flash[:notice] = "Budget limit created successfully"
      redirect_to @category
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @budget_limit.update(budget_limit_params)
      flash[:notice] = "Budget limit updated successfully"
      redirect_to @budget_limit.category
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private
  
  def set_category
    @category = Category.find(params[:category_id])
  end
  
  def set_budget_limit
    @budget_limit = BudgetLimit.find(params[:id])
  end
  
  def budget_limit_params
    params.require(:budget_limit).permit(:max_percentage, :active)
  end
end
