class ImpactAssessmentsController < ApplicationController
  before_action :require_login
  before_action :set_category, only: [:new, :create]
  before_action :set_impact_assessment, only: [:edit, :update]
  before_action :authorize_impact_assessment, only: [:new, :create, :edit, :update]

  def new
    @impact_assessment = @category.build_impact_assessment
  end

  def create
    @impact_assessment = @category.build_impact_assessment(impact_assessment_params)
    
    if @impact_assessment.save
      flash[:notice] = "Impact assessment created successfully"
      redirect_to @category
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @category = @impact_assessment.category
  end

  def update
    if @impact_assessment.update(impact_assessment_params)
      flash[:notice] = "Impact assessment updated successfully"
      redirect_to @impact_assessment.category
    else
      @category = @impact_assessment.category
      render :edit, status: :unprocessable_entity
    end
  end

  private
  
  def set_category
    @category = Category.find(params[:category_id])
  end
  
  def set_impact_assessment
    @impact_assessment = ImpactAssessment.find(params[:id])
  end
  
  def authorize_impact_assessment
    # Only admins and category creators can manage impact assessments
    unless current_user.admin? || (@category&.votes&.exists?(user: current_user) && @category&.votes&.where(user: current_user).first&.amount.to_f > 0)
      flash[:alert] = "You don't have permission to manage impact assessments for this category"
      redirect_to @category || @impact_assessment.category
    end
  end
  
  def impact_assessment_params
    params.require(:impact_assessment).permit(
      :sustainability_rating, 
      :people_impacted, 
      :implementation_duration, 
      :cost_efficiency_rating, 
      :description
    )
  end
end
