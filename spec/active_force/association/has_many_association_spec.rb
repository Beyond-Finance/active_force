require 'spec_helper'

module ActiveForce
  module Association
    describe HasManyAssociation do
      let(:parent) { Class.new(ActiveForce::SObject) }

      describe '#sfdc_association_field' do
        subject(:field) { association.sfdc_association_field }

        context 'when an explicit relationship name ends in __r' do
          let(:association) { HasManyAssociation.new parent, :featured_posts, model: 'Post', relationship_name: 'Featured_Post__r' }

          it 'uses the name as given' do
            expect(field).to eq 'Featured_Post__r'
          end
        end

        context 'when an explicit relationship name ending in __r is already plural' do
          let(:association) { HasManyAssociation.new parent, :featured_posts, model: 'Post', relationship_name: 'Featured_Posts__r' }

          it 'uses the name as given' do
            expect(field).to eq 'Featured_Posts__r'
          end
        end

        context 'when an explicit relationship name ends in __c' do
          let(:association) { HasManyAssociation.new parent, :pinned_posts, model: 'Post', relationship_name: 'Pinned_Post__c' }

          it 'converts it to a pluralized __r name' do
            expect(field).to eq 'Pinned_Posts__r'
          end
        end

        context 'when an explicit relationship name has no suffix' do
          let(:association) { HasManyAssociation.new parent, :featured_posts, model: 'Post', relationship_name: 'FeaturedPost' }

          it 'pluralizes it' do
            expect(field).to eq 'FeaturedPosts'
          end
        end

        context 'when no relationship name is given for a custom object' do
          let(:association) { HasManyAssociation.new parent, :posts }

          it 'uses the pluralized table name with __r' do
            expect(field).to eq 'Posts__r'
          end
        end

        context 'when no relationship name is given for a standard object' do
          let(:association) { HasManyAssociation.new parent, :opportunities, model: 'Opportunity' }

          it 'uses the pluralized table name' do
            expect(field).to eq 'Opportunities'
          end
        end
      end
    end
  end
end
