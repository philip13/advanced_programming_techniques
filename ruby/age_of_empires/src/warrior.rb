class Warrior
  attr_accessor :name, :energy, :attack_power, :defense_power

  def initialize(name, energy, attack_power, defense_power)
    @name = name
    @energy = energy
    @attack_power = attack_power
    @defense_power = defense_power
  end


  def attack other_warrior
    if self.attack_power >= other_warrior.attack_power
      damage = self.attack_power - other_warrior.defense_power
      other_warrior.receive_damage damage
    end
  end

  def receive_damage damage
    self.energy = self.energy - damage
  end

end

