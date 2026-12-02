-- =============================================================================
-- Wheels Alpes – Entrega 3 – Punto 5
-- Objetos de Oracle que usa la app APEX (12163) para comunicarse con la API REST
-- de MongoDB. Ejecutar en el esquema de la aplicación (SQL Workshop > SQL Scripts).
-- =============================================================================

-- URL pública de la API y llave (se actualizan sin recompilar el paquete)
create table wa_config (clave varchar2(50) primary key, valor varchar2(4000));
insert into wa_config values ('API_URL', 'https://CAMBIAR.trycloudflare.com');
insert into wa_config values ('API_KEY', 'CAMBIAR');
commit;

create or replace package wa_mongo as
  -- La URL y la llave se leen de la tabla WA_CONFIG (claves API_URL y API_KEY)
  function g_url return varchar2;
  function g_key return varchar2;
  function get(p_path in varchar2) return clob;
  function enviar(p_metodo in varchar2, p_path in varchar2, p_body in clob default null) return varchar2;
  function fecha(p_iso in varchar2) return date;
  function q(p_valor in varchar2) return varchar2;
end wa_mongo;
/

create or replace package body wa_mongo as

  function cfg(p in varchar2) return varchar2 is l varchar2(4000);
  begin select valor into l from wa_config where clave = p; return l;
  exception when no_data_found then return null; end cfg;

  function g_url return varchar2 is begin return rtrim(cfg('API_URL'), '/'); end;
  function g_key return varchar2 is begin return cfg('API_KEY'); end;

  procedure poner_encabezados is
  begin
    apex_web_service.g_request_headers.delete;
    apex_web_service.g_request_headers(1).name  := 'Content-Type';
    apex_web_service.g_request_headers(1).value := 'application/json';
    apex_web_service.g_request_headers(2).name  := 'x-api-key';
    apex_web_service.g_request_headers(2).value := g_key;
  end poner_encabezados;

  function get(p_path in varchar2) return clob is
    l_resp clob;
  begin
    poner_encabezados;
    l_resp := apex_web_service.make_rest_request(p_url => g_url || p_path, p_http_method => 'GET');
    if apex_web_service.g_status_code >= 400 then
      return '{"items":[],"kpis":[],"evolucion":[]}';
    end if;
    return l_resp;
  end get;

  function enviar(p_metodo in varchar2, p_path in varchar2, p_body in clob default null) return varchar2 is
    l_resp clob;
    l_msg  varchar2(4000);
  begin
    poner_encabezados;
    l_resp := apex_web_service.make_rest_request(p_url => g_url || p_path, p_http_method => p_metodo, p_body => nvl(p_body, '{}'));
    begin
      l_msg := json_value(l_resp, '$.mensaje');
    exception when others then l_msg := null;
    end;
    if apex_web_service.g_status_code >= 400 then
      raise_application_error(-20001, nvl(l_msg, 'Error ' || apex_web_service.g_status_code || ' al llamar la API'));
    end if;
    return l_msg;
  end enviar;

  function fecha(p_iso in varchar2) return date is
  begin
    if p_iso is null then return null; end if;
    return cast(from_tz(to_timestamp(substr(p_iso, 1, 19), 'YYYY-MM-DD"T"HH24:MI:SS'), 'UTC') at time zone 'America/Bogota' as date);
  end fecha;

  function q(p_valor in varchar2) return varchar2 is
  begin
    return utl_url.escape(p_valor, true, 'UTF-8');
  end q;

end wa_mongo;
/
