-- 1. Tabla para Capricho (E-commerce y Delivery GPS)
CREATE TABLE IF NOT EXISTS leads_clientes (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  telefono VARCHAR(20) NOT NULL,
  nombre VARCHAR(100),
  pedido_detalle TEXT,
  zona_entrega VARCHAR(100),
  latitud NUMERIC,
  longitud NUMERIC,
  costo_envio NUMERIC(10,2) DEFAULT 0,
  total_pagar NUMERIC(10,2),
  estado_pago VARCHAR(30) DEFAULT 'pendiente' -- pendiente, comprobante_enviado, confirmado
);

-- 2. Tabla para Magia Herbolaria (Tráfico Meta Ads y Consultas)
CREATE TABLE IF NOT EXISTS leads_herbolaria (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  telefono VARCHAR(20) NOT NULL,
  nombre VARCHAR(100),
  origen_anuncio VARCHAR(100),
  servicio_interes VARCHAR(150),
  requiere_asesor BOOLEAN DEFAULT FALSE,
  estado VARCHAR(30) DEFAULT 'nuevo'
);

-- 3. Tabla para Botify (Calificación B2B y Cotizaciones)
CREATE TABLE IF NOT EXISTS leads_agencia (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  telefono VARCHAR(20) NOT NULL,
  nombre_contacto VARCHAR(100),
  nombre_negocio VARCHAR(150),
  rubro VARCHAR(100),
  tipo_cliente VARCHAR(30), -- empresa_formal | local_pequeno
  plan_recomendado VARCHAR(50), -- Plan 1 | Plan 2 | Plan 3
  estado_embudo VARCHAR(30) DEFAULT 'cotizado' -- cotizado, demo_enviada, anticipo_50, cerrado
);

-- Activar Row Level Security (RLS) para acceso exclusivo vía service_role
ALTER TABLE leads_clientes ENABLE ROW LEVEL SECURITY;
ALTER TABLE leads_herbolaria ENABLE ROW LEVEL SECURITY;
ALTER TABLE leads_agencia ENABLE ROW LEVEL SECURITY;
