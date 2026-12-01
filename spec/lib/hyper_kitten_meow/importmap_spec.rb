require "rails_helper"

RSpec.describe "Engine import map" do
  def preloads(entry_point)
    Rails.application.importmap.preloaded_module_paths(
      resolver: ActionController::Base.helpers,
      entry_point: entry_point,
      cache_key: "spec-#{entry_point}"
    )
  end

  it "preloads the admin's modules for the admin entry point" do
    expect(preloads("hyper_kitten_meow/application")).to include(
      a_string_matching(%r{/hyper_kitten_meow/application-.*\.js}),
      a_string_matching(/lexxy/),
      a_string_matching(/sortablejs/)
    )
  end

  it "preloads none of them for a host app's own entry point" do
    expect(preloads("application")).to be_empty
  end
end
