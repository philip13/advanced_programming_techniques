require 'minitest/autorun'
require_relative '../src/swordsman'

class SwordsmanTest < Minitest::Test
  def before_setup
    @higlander = Swordsman.new("Higlander", 120, 25, 15, 3)
  end

  def test_swordsman_initialization
    assert_equal "Higlander", @higlander.name
    assert_equal 120, @higlander.energy
    assert_equal 75, @higlander.attack_power
    assert_equal 15, @higlander.defense_power
  end

  def test_warrior_attack
    soldier = Warrior.new("Soldier", 80, 15, 5)
    # higlander attack with 25 and soldier with 5
    # 75 - 5 = 70
    # soldier energy = 80 - 70 = 10
    @higlander.attack soldier
    assert_equal 10, soldier.energy
  end
end