-- Shortcodes del blog.
--
--  {{< kpi valor="8,7%" etiqueta="Tasa de desempleo" variacion="▼ 0,3 pp" tono="positivo" >}}
--      tono: positivo | negativo | neutro (por defecto neutro)
--      Pon varios dentro de un bloque ::: {.kpi-fila} ... ::: separados por líneas en blanco.
--
--  {{< dashboard url="https://lookerstudio.google.com/embed/..." url-oscuro="..." alto="720" titulo="..." >}}
--      url-oscuro es opcional: si existe, se usa cuando el lector activa el modo oscuro.
--      alto es opcional (en píxeles). Sin alto, el panel usa proporción 16:9.

local function texto(kwargs, clave, defecto)
  local v = kwargs[clave]
  if v == nil then return defecto end
  v = pandoc.utils.stringify(v)
  if v == "" then return defecto end
  return v
end

local function escapar(s)
  return (s:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub('"', "&quot;"))
end

local function salida(html, contexto)
  if contexto == "inline" or contexto == "text" then
    return pandoc.RawInline("html", html)
  end
  return pandoc.RawBlock("html", html)
end

return {
  ["kpi"] = function(args, kwargs, meta, raw_args, contexto)
    local valor = escapar(texto(kwargs, "valor", "—"))
    local etiqueta = escapar(texto(kwargs, "etiqueta", ""))
    local variacion = escapar(texto(kwargs, "variacion", ""))
    local tono = texto(kwargs, "tono", "neutro")
    if tono ~= "positivo" and tono ~= "negativo" then tono = "neutro" end
    local html = '<div class="kpi">'
      .. '<span class="kpi-etiqueta">' .. etiqueta .. '</span>'
      .. '<span class="kpi-valor">' .. valor .. '</span>'
    if variacion ~= "" then
      html = html .. '<span class="kpi-var ' .. tono .. '">' .. variacion .. '</span>'
    end
    html = html .. '</div>'
    return salida(html, contexto)
  end,

  ["dashboard"] = function(args, kwargs, meta, raw_args, contexto)
    local url = escapar(texto(kwargs, "url", "about:blank"))
    local oscuro = texto(kwargs, "url-oscuro", nil)
    local alto = texto(kwargs, "alto", nil)
    local titulo = escapar(texto(kwargs, "titulo", "Dashboard"))
    local clases = "dashboard-marco"
    local estilo = ""
    if alto then
      estilo = ' style="height:' .. escapar(alto):gsub("px$", "") .. 'px"'
    else
      clases = clases .. " proporcion"
    end
    local extra = ""
    if oscuro then extra = ' data-src-oscuro="' .. escapar(oscuro) .. '"' end
    local html = '<div class="' .. clases .. '"' .. estilo .. '>'
      .. '<iframe src="' .. url .. '"' .. extra .. ' title="' .. titulo .. '" loading="lazy" allowfullscreen></iframe>'
      .. '</div>'
    return salida(html, contexto)
  end,
}
