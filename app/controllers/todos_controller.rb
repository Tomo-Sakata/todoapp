class TodosController < ApplicationController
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
    @todo = Todo.find(params[:id])  
  end

  def edit
    @todo = Todo.find(params[:id])
  end

  def update
    @todo = Todo.find(params[:id])
    if @todo.update(todo_params)
      redirect_to todo_path(@todo), notice: "Todo was updated successfully!"
    else
      render 'edit'
    end
  end

  private
  def todo_params
    params.require(:todo).permit(:name, :description)
  end
end