class MangasController < ApplicationController
  before_action :set_manga, only: %i[ show edit update destroy ]

  def index
    @mangas = Manga.all
  end

  def show
  end

  def new
    @manga = Manga.new
  end

  def create
    @manga = Manga.new(manga_params)

    if @manga.save
      redirect_to @manga
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @manga.update(manga_params)
      redirect_to @manga
    else
      render :edit, status: :unporcessable_entity
    end
  end

  def destroy
    @manga.destroy
    redirect_to mangas_path
  end

  private
    def set_manga
      @manga = Manga.find(params[:id])
    end

    def manga_params
      params.expect(manga: [ :name, :author, :chapters, :finished, :withdrawn ])
    end
end
