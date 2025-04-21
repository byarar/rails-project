class EntriesController < ApplicationController
before_action :authenticate_user!, except: [:index]

    def index
        @entries = Entry.all
    end

    def new
        @entry = Entry.new
    end

    def create
        @entry = Entry.new(entry_params)
        @entry.save
    end
    
    private

    def entry_params
        params.require(:entry).permit(:title, :body)
    end
end