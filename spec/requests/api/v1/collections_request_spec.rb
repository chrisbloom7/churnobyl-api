# frozen_string_literal: true

require 'rails_helper'

RSpec.describe '/v1/collections', type: :request do
  let(:json) { response.parsed_body }
  let(:basic_npc) { Collection.named('basic_npc') }

  before { load Rails.root.join('db/seeds.rb') }

  describe 'GET /v1/collections' do
    it 'lists the seeded collections' do
      get '/v1/collections', as: :json

      expect(response).to have_http_status(:ok)
      expect(json.pluck('name')).to contain_exactly('basic_npc', 'expanse_npc', 'statted_expanse_npc')
      expect(json).to include(
        a_hash_including('id' => basic_npc.id, 'name' => 'basic_npc', 'default_label' => 'Basic NPC')
      )
    end
  end

  describe 'GET /v1/collections/:id' do
    it 'returns the collection with its templates and their generators' do
      get "/v1/collections/#{basic_npc.id}", as: :json

      expect(response).to have_http_status(:ok)
      expect(json).to include('id' => basic_npc.id, 'name' => 'basic_npc', 'default_label' => 'Basic NPC')
      expect(json['templates']).to eq(
        [
          { 'label' => 'First Name', 'generator' => { 'id' => 'first_names', 'name' => 'FirstName' } },
          { 'label' => 'Surname', 'generator' => { 'id' => 'hyphenated_surnames', 'name' => 'HyphenatedSurname' } },
          { 'label' => 'Age', 'generator' => { 'id' => 'age_groups', 'name' => 'AgeGroup' } },
          { 'label' => 'Attitude', 'generator' => { 'id' => 'attitudes', 'name' => 'Attitude' } },
          { 'label' => 'Ancestry', 'generator' => { 'id' => 'mixed_ancestries', 'name' => 'MixedAncestry' } },
          { 'label' => 'Gender', 'generator' => { 'id' => 'gender_expressions', 'name' => 'GenderExpression' } }
        ]
      )
    end
  end

  describe 'GET /v1/collections/:id/generate' do
    it 'returns a generated value for each template, under the default label' do
      get "/v1/collections/#{basic_npc.id}/generate", as: :json

      expect(response).to have_http_status(:ok)
      expect(json['title']).to eq('Basic NPC')
      expect(json['data'].pluck('label')).to eq(['First Name', 'Surname', 'Age', 'Attitude', 'Ancestry', 'Gender'])
      expect(json['data'].pluck('data')).to all(be_present)
    end
  end

  describe 'a collection that does not exist' do
    around do |example|
      # The test environment re-raises exceptions; turn on the production behavior to see the status code.
      env_config = Rails.application.env_config
      original = env_config.slice('action_dispatch.show_exceptions', 'action_dispatch.show_detailed_exceptions')
      env_config['action_dispatch.show_exceptions'] = true
      env_config['action_dispatch.show_detailed_exceptions'] = false
      example.run
    ensure
      env_config.merge!(original)
    end

    it 'responds 404 to show' do
      get '/v1/collections/0', as: :json

      expect(response).to have_http_status(:not_found)
    end

    it 'responds 404 to generate' do
      get '/v1/collections/0/generate', as: :json

      expect(response).to have_http_status(:not_found)
    end
  end
end
