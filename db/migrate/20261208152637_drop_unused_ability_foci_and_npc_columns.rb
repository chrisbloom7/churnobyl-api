# frozen_string_literal: true

# db/schema.rb used to carry an ability_foci table and some npcs columns (type, the ability scores)
# that no migration ever created and no code ever used, so migrating an empty database did not
# reproduce the schema. Drop them. The guards make this a no-op on a database that was built from
# the migrations alone (it never had them) and a cleanup on one that was loaded from the old schema.
class DropUnusedAbilityFociAndNPCColumns < ActiveRecord::Migration[6.0]
  UNUSED_NPC_COLUMNS = %i[
    type accuracy communication constitution dexterity fighting intelligence perception strength willpower
  ].freeze

  def up
    # ability_foci has a foreign key to npcs, so it goes first.
    drop_table :ability_foci, if_exists: true

    columns = UNUSED_NPC_COLUMNS.select { |column| column_exists?(:npcs, column) }
    remove_columns :npcs, *columns if columns.any?
  end

  def down
    raise ActiveRecord::IrreversibleMigration,
          'The dropped ability_foci table and npcs columns were never created by a migration'
  end
end
