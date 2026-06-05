class CharactersController < ApplicationController
  before_action :set_character, only: %i[ show edit update destroy ]
  require "fantasy_character_generator"

  # GET /characters or /characters.json
  def index
    @characters = Character.all
  end

  # GET /characters/1 or /characters/1.json
  def show
  end

  # GET /characters/new
  def new
    @character = Character.new
  end

  # GET /characters/1/edit
  def edit
  end

  # POST /characters or /characters.json
  def create
    @character = Character.new(character_params)

    respond_to do |format|
      if @character.save
        format.html { redirect_to @character, notice: "Character was successfully created." }
        format.json { render :show, status: :created, location: @character }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @character.errors, status: :unprocessable_content }
      end
    end
  end

  def generate
    generator = ::FantasyCharacterGenerator::Generator::CharacterGenerator.new
    generated = generator.generate

    character = Character.create!(
      name: generated.name,
      class_name: generated.character_class.name,
      level: generated.level,

      race: generated.race.name,
      hp: generated.max_hp,
      mana: generated.attributes.modifier_for(:intelligence), # или как у тебя принято
      description: build_description(generated)
    )

    redirect_to character
  end

  # PATCH/PUT /characters/1 or /characters/1.json
  def update
    respond_to do |format|
      if @character.update(character_params)
        format.html { redirect_to @character, notice: "Character was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @character }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @character.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /characters/1 or /characters/1.json
  def destroy
    @character.destroy!

    respond_to do |format|
      format.html { redirect_to characters_path, notice: "Character was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_character
      @character = Character.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def character_params
      params.expect(
        character: [
          :name,
          :class_name,
          :level,
          :race,
          :hp,
          :mana,
          :description
        ]
      )
    end
    def build_description(generated)
      <<~TEXT
        STR: #{generated.attributes.strength}
        DEX: #{generated.attributes.dexterity}
        CON: #{generated.attributes.constitution}
        INT: #{generated.attributes.intelligence}
        WIS: #{generated.attributes.wisdom}
        CHA: #{generated.attributes.charisma}
      TEXT
    end
end
