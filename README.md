# 🤖 Production WhatsApp AI Agents (n8n + Evolution API + Supabase)

Arquitecturas de agentes conversacionales en producción diseñadas para operar bajo infraestructura **self-hosted (Docker)** con costos operativos cercanos a $0, integrando LLMs de baja latencia (Groq / Gemini), persistencia en PostgreSQL (Supabase) y reglas de negocio deterministas.

## 🏗️ Stack Tecnológico
* **Orquestación:** n8n (Self-hosted en Docker)
* **Gateway WhatsApp:** Evolution API
* **Modelos de Lenguaje:** Groq (`gpt-oss-120b` / Llama) & Google Gemini
* **Base de Datos & Memoria:** Supabase (PostgreSQL)

## 📂 Flujos Incluidos

### 1. E-Commerce & Cálculo Logístico por GPS (`/01-ecommerce-gps-delivery`)
Agente de ventas para repostería artesanal en Guayaquil (**Capricho**).
* Extracción de coordenadas GPS (`locationMessage` / `liveLocationMessage`) para cálculo automático de tarifas de delivery por zona.
* Escudos de seguridad contra mensajes en grupos, notas de voz no soportadas y alucinaciones de precios.
* Persistencia automática de clientes y estado de pedidos en Supabase.

### 2. Optimizador de Tráfico Meta Ads (`/02-ads-traffic-optimizer`)
Asistente comercial diseñado para absorber picos de tráfico desde campañas *Click-to-WhatsApp* (**Magia Herbolaria**).
* **Zero-Token First Response:** Intercepta palabras clave de anuncios mediante reglas deterministas (`If`) antes de invocar al LLM.
* **Debounce / Anti-ráfaga:** Agrupa múltiples mensajes consecutivos del usuario en una sola inferencia para reducir consumo de API en un ~65%.

### 3. Calificador B2B y Tarifario Dinámico (`/03-b2b-lead-qualifier`)
Embudo de ventas consultivo para servicios tecnológicos (**Botify**).
* Clasificación automática del prospecto (Empresa Formal vs. Comercio Local) mediante preguntas de diagnóstico.
* Entrega dinámica de proformas con desglose tributario (IVA 15%) o precios finales cerrados según el perfil detectado.

## ⚙️ Instalación Rápida
1. Copia `.env.example` a `.env` y completa tus credenciales.
2. Ejecuta `schema-supabase.sql` en el SQL Editor de **Supabase**.
3. Importa el archivo `.json` deseado en tu instancia de **n8n**.
