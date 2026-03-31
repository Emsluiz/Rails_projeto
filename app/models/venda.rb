class Venda < ApplicationRecord
  has_many :item_vendas
  accepts_nested_attributes_for :item_vendas

  def calcular_total
    self.total = item_vendas.map { |i| i.quantidade * i.preco_unitario }.sum
  end
end