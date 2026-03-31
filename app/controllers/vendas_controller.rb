class VendasController < ApplicationController
  def new
    @venda = Venda.new
    @produtos = Produto.all
  end

  def create
    @venda = Venda.new

    params[:itens].each do |item|
      produto = Produto.find(item[:produto_id])
      
      @venda.item_vendas.build(
        produto: produto,
        quantidade: item[:quantidade],
        preco_unitario: produto.preco
      )

      produto.update(estoque: produto.estoque - item[:quantidade].to_i)
    end

    @venda.calcular_total

    if @venda.save
      redirect_to root_path, notice: "Venda realizada!"
    else
      render :new
    end
  end
end