# frozen_string_literal: true

# Organizes train wagons and routing information using packing and unpacking.
class LocomotiveEngineer
  class << self
    def generate_list_of_wagons(*wagon_ids)
      wagon_ids
    end

    def fix_list_of_wagons(wagon_ids, missing_wagons)
      first, second, locomotive, *remaining = wagon_ids
      [locomotive, *missing_wagons, *remaining, first, second]
    end

    def add_missing_stops(route, **stops)
      { **route, stops: stops.values }
    end

    def extend_route_information(route, more_route_information)
      { **route, **more_route_information }
    end
  end
end
