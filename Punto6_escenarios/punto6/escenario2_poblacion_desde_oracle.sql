-- =============================================================================
-- Wheels Alpes – Entrega 3 – Punto 6, Escenario 2
-- Población de MongoDB con los datos REALES de Oracle (consistencia entre bases).
--   1. WA_JSON_POBLAR arma un JSON con USUARIO (+ roles) y los VIAJE COMPLETADOS con
--      sus pasajeros ACEPTADOS y la localidad de la primera parada.
--   2. El bloque final lo envía a POST /api/admin/poblar; la API inserta usuarios y
--      viajes con los mismos identificadores y genera reseñas y calificaciones de
--      prueba (semilla fija => reproducible).
-- Resultado obtenido: usuarios 173, viajes 178, resenas 402 (360 PUBLICADA, 18 DESTACADA,
-- 24 ELIMINADA), calificaciones_pasajeros 367, 0 documentos rechazados por los validadores.
-- =============================================================================
create or replace function wa_json_poblar return clob is l clob;
begin
  select json_object(
    'usuarios' value (
      select json_arrayagg(json_object(
               'documento_identidad' value u.documento_identidad, 'nombre' value u.nombre, 'apellido' value u.apellido,
               'universidad' value u.universidad, 'correo' value u.correo_institucional,
               'roles' value json_array(
                   case when exists (select 1 from conductor c where c.documento_identidad = u.documento_identidad) then 'CONDUCTOR' end,
                   case when exists (select 1 from pasajero p where p.documento_identidad = u.documento_identidad) then 'PASAJERO' end
                   absent on null)
             returning clob) returning clob)
        from usuario u),
    'viajes' value (
      select json_arrayagg(json_object(
               'id_viaje' value v.id_viaje,
               'conductor_doc' value ve.documento_identidad_conductor,
               'conductor_nombre' value cu.nombre || ' ' || cu.apellido,
               'placa' value v.placa_vehiculo,
               'hora_salida' value to_char(sys_extract_utc(from_tz(v.hora_estimada_salida, 'America/Bogota')), 'YYYY-MM-DD"T"HH24:MI:SS"Z"'),
               'hora_llegada' value to_char(sys_extract_utc(from_tz(nvl(v.hora_llegada, v.hora_estimada_salida), 'America/Bogota')), 'YYYY-MM-DD"T"HH24:MI:SS"Z"'),
               'id_localidad' value (select min(p.id_localidad) keep (dense_rank first order by p.id_parada) from parada p where p.id_viaje = v.id_viaje),
               'localidad' value (select min(l.nombre) keep (dense_rank first order by p.id_parada) from parada p join localidad l on l.id_localidad = p.id_localidad where p.id_viaje = v.id_viaje),
               'pasajeros' value (
                  select json_arrayagg(json_object('doc' value x.doc, 'nombre' value x.nombre) returning clob)
                    from (select distinct s.documento_identidad_pasajero doc, pu.nombre || ' ' || pu.apellido nombre
                            from parada p2
                            join solicitud s on s.id_parada = p2.id_parada and s.estado_solicitud = 'ACEPTADA'
                            join usuario pu on pu.documento_identidad = s.documento_identidad_pasajero
                           where p2.id_viaje = v.id_viaje) x)
             returning clob) returning clob)
        from viaje v
        join vehiculo ve on ve.placa = v.placa_vehiculo
        join usuario cu on cu.documento_identidad = ve.documento_identidad_conductor
       where v.estado_viaje = 'COMPLETADO')
    returning clob) into l from dual;
  return l;
end;
/

-- Envío a la API (ejecutar en SQL Commands)
declare l clob;
begin
  apex_web_service.g_request_headers.delete;
  apex_web_service.g_request_headers(1).name := 'Content-Type'; apex_web_service.g_request_headers(1).value := 'application/json';
  apex_web_service.g_request_headers(2).name := 'x-api-key';    apex_web_service.g_request_headers(2).value := wa_mongo.g_key;
  l := apex_web_service.make_rest_request(p_url => wa_mongo.g_url || '/api/admin/poblar', p_http_method => 'POST',
                                          p_body => wa_json_poblar, p_transfer_timeout => 170);
  dbms_output.put_line('HTTP ' || apex_web_service.g_status_code);
  dbms_output.put_line(dbms_lob.substr(l, 3000, 1));
end;
/
