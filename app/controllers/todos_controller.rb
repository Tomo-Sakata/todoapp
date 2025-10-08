class TodosController < ApplicationController
  before_action :set_todo, only: [:show, :edit, :update, :destroy]
  def index
  @todos = Todo.all
  end

  def new
    @todo = Todo.new
  end

  def create
    @todo = Todo.new(todo_params)
    if @todo.save
      #古い書き方
      #flash[:notice] = "Todo was created successfully!"
      #新しい書き方
      redirect_to todo_path(@todo), notice: "Todo was created successfully!"
    else
    render :new, status: :unprocessable_entity
    end
  end

  def show
  end

  def edit
  end

  def update
    if @todo.update(todo_params)
      redirect_to (@todo), notice: "Todo was updated successfully!"
    else
      render:edit, status: :unprocessable_entity
    end
  end

  def destroy
    @todo.destroy
    flash[:notice] = "「#{@todo.name}」を削除しました。"
    redirect_to todos_path 

  end


  private

  def set_todo
    @todo = Todo.find(params[:id])
  end

  def todo_params
    params.require(:todo).permit(:name, :description)
  end

end