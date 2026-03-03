# ====================================================================
# PAPER 1 - HANK: Função Impulso-Resposta (IRF) 
# Objeto: Choque de Oferta em Agentes Heterogêneos em Cascavel/PR
# ====================================================================

using Plots

println("Simulando Dinâmica de Choque para o Artigo...")

# 1. PARÂMETROS DE CALIBRAGEM (Baseados na Unioeste)
cesta_ss = 585.57      
renda_baixa = 1262.0   
renda_media = 1735.0   
renda_alta = 6313.0    

# 2. CONFIGURAÇÃO DO CHOQUE
periodos = 12          
rho = 0.6              
choque_inicial = 0.10  

# 3. VETORES DE RESULTADO
irf_baixa = zeros(periodos)
irf_media = zeros(periodos)
irf_alta = zeros(periodos)

# 4. ALGORITMO DA DINÂMICA
current_shock = choque_inicial

for t in 1:periodos
    p_cesta_t = cesta_ss * (1 + current_shock)
    
    # Agente Baixa
    cons_ss_b = renda_baixa - cesta_ss
    cons_t_b = renda_baixa - p_cesta_t
    irf_baixa[t] = ((cons_t_b / cons_ss_b) - 1) * 100
    
    # Agente Média
    cons_ss_m = renda_media - cesta_ss
    cons_t_m = renda_media - p_cesta_t
    irf_media[t] = ((cons_t_m / cons_ss_m) - 1) * 100
    
    # Agente Alta
    cons_ss_a = renda_alta - cesta_ss
    cons_t_a = renda_alta - p_cesta_t
    irf_alta[t] = ((cons_t_a / cons_ss_a) - 1) * 100
    
    # Decaimento do choque
    global current_shock *= rho
end

# 5. PLOTAGEM ACADÊMICA (Corrigida)
grafico = plot(0:periodos-1, irf_baixa, label="Classe Baixa", color=:red, lw=3, marker=:circle, grid=true)
plot!(grafico, 0:periodos-1, irf_media, label="Classe Media", color=:blue, lw=3, marker=:square)
plot!(grafico, 0:periodos-1, irf_alta, label="Classe Alta", color=:green, lw=3, marker=:utriangle)

hline!(grafico, [0], color=:black, linestyle=:dash, label="")
title!(grafico, "Resposta do Consumo a um Choque de +10% na Cesta Basica")
ylabel!(grafico, "Variacao no Consumo (%)")
xlabel!(grafico, "Meses apos o Choque")

display(grafico)
println("✅ Gráfico IRF gerado com sucesso!")
