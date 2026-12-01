# Preloaded only for the admin entry point, so host apps' public pages don't
# fetch the admin's editor and CDN modules. Host apps pin what they use.
admin = "hyper_kitten_meow/application"

pin "@hotwired/turbo-rails", to: "https://ga.jspm.io/npm:@hotwired/turbo-rails@8.0.20/app/javascript/turbo/index.js", preload: admin
pin "@hotwired/stimulus", to: "stimulus.min.js", preload: admin
pin "@hotwired/stimulus-loading", to: "stimulus-loading.js", preload: admin
pin "sortablejs", to: "https://ga.jspm.io/npm:sortablejs@1.15.0/modular/sortable.esm.js", preload: admin
pin "lexxy", to: "lexxy.js", preload: admin

pin_all_from HyperKittenMeow::Engine.root.join("app/assets/javascripts/hyper_kitten_meow/controllers"), under: "hyper_kitten_meow/controllers", preload: admin
pin "hyper_kitten_meow/application", preload: admin
pin "@rails/activestorage", to: "https://ga.jspm.io/npm:@rails/activestorage@7.0.4/app/assets/javascripts/activestorage.esm.js", preload: admin
pin "@hotwired/turbo", to: "https://ga.jspm.io/npm:@hotwired/turbo@8.0.20/dist/turbo.es2017-esm.js", preload: admin
pin "@rails/actioncable/src", to: "https://ga.jspm.io/npm:@rails/actioncable@8.0.0/src/index.js", preload: admin
