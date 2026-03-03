require "minitest/autorun"
require_relative "../src/warrior"

class WarriorTest < Minitest::Test
  def before_setup
    @conan = Warrior.new("Conan", 100, 20, 10)
  end

  def test_warrior_initialization
    assert_equal "Conan", @conan.name
    assert_equal 100, @conan.energy
    assert_equal 20, @conan.attack_power
    assert_equal 10, @conan.defense_power
  end

  def test_warrior_attack
    soldier = Warrior.new("Soldier", 80, 15, 5)
    # conan attack with 20 and soldier defense with 5
    # 20 - 5 = 15
    # soldier energy = 80 - 15 = 65
    @conan.attack soldier
    assert_equal 65, soldier.energy
  end
end
