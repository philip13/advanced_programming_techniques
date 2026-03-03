require_relative './warrior'
require_relative './blade'

class Swordsman < Warrior
  attr_accessor :blade

  def initialize(name, energy, attack_power, defense_power, blade_power)
    super(name, energy, attack_power, defense_power)
    @blade = Blade.new(blade_power)
  end

  def attack_power
    super() * self.blade.attack_power
  end
end