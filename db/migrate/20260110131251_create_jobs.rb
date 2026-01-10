class CreateJobs < ActiveRecord::Migration[8.1]
  def change
    create_table :jobs do |t|
      t.string :title
      t.text :description
      t.string :location
      t.references :recruiter, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
