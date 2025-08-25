# -*- encoding: utf-8 -*-
$:.push File.expand_path("../lib", __FILE__)
require "ubiquo_jobs/version"

Gem::Specification.new do |s|
  s.name        = "ubiquo_jobs"
  s.version     = UbiquoJobs.version
  s.authors     = ["Jordi Beltran", "Albert Callarisa", "Bernat Foj", "Eric Garcia", "Felip Ladrón", "David Lozano", "Toni Reina", "Ramon Salvadó", "Arnau Sánchez"]
  s.homepage    = "http://www.ubiquo.me"
  s.summary     = %q{Provides a simple way to create background jobs and workers that will execute them}
  s.description = %q{Asynchronous background jobs and workers with priorities, dependencies, and web interface}

  s.rubyforge_project = "ubiquo_jobs"

  s.files         = `git ls-files`.split("\n")
  s.test_files    = `git ls-files -- {test,spec,features}/*`.split("\n")
  s.executables   = `git ls-files -- bin/*`.split("\n").map{ |f| File.basename(f) }
  s.require_paths = ["lib"]

  s.add_runtime_dependency "ubiquo_core", ["~> 0.10.0"]
  s.add_development_dependency "sqlite3", "~> 1.3"
  s.add_development_dependency "pg", "0.18.0"
  s.add_development_dependency "mysql2", ">= 0.4", "< 0.6"
  s.add_development_dependency "mocha", "~> 0.10.0"
  # s.add_development_dependency "debugger", "~> 1.2.0"

end
