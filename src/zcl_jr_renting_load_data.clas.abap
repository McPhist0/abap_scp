CLASS zcl_jr_renting_load_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_JR_RENTING_LOAD_DATA IMPLEMENTATION.


    method if_oo_adt_classrun~main.
    DATA: lt_brands type table of zrent_jr_brands,
          lt_cars   type table of zrent_jr_cars,
          lt_customers type table of zrent_jr_custome.
**********************************************************************
          lt_brands = VALUE #(
          ( marca = 'Aston Martin'  url = 'https://www.autobild.es/sites1')
          ( marca = 'Audi'          url = 'https://www.autobild.es/sites2')
          ( marca = 'Bugatti'       url = 'https://www.autobild.es/sites3')
          ( marca = 'Ferrari'       url = 'https://www.autobild.es/sites4')
          ( marca = 'Ford'          url = 'https://www.autobild.es/sites5')
          ( marca = 'Honda'         url = 'https://www.autobild.es/sites6')
          ( marca = 'BNW'           url = 'https://www.autobild.es/sites7')
          ).
          delete from ZRENT_JR_BRANDS.
          INSERT ZRENT_JR_BRANDS from TABLE @lt_brands.

          SELECT * FROM ZRENT_JR_BRANDS INto TABLE @lt_brands.
          out->write( sy-dbcnt ).
          out->write( 'ZRENT_JR_BRANDS data inserted successfully!!!' ).

**********************************************************************
          lt_cars = VALUE #(
          ( matricula = '234DRE'    marca = 'BMW'           modelo = 'SERIE 3'  color = 'AZUL'     motor = '2.0'     potencia = '180'  und_potencia = 'CV'  combustible = 'GASOLINA'   consumo = '4.20'   fecha_fabr = '20200503'    puertas = '3'   precio =
'85'    moneda = 'USD'    alquilado = 'X'     alq_desde = '20250101'     alq_hasta = '20250201' )
          ( matricula = '454KUT'    marca = 'Honda'         modelo = 'CCE'      color = 'BLANCO'   motor = '3.0'     potencia = '380'  und_potencia = 'CV'  combustible = 'GASOLINA'   consumo = '4.20'   fecha_fabr = '20210503'    puertas = '4'   precio =
'85'    moneda = 'USD'    alquilado = 'X'     alq_desde = '20250201'     alq_hasta = '20250301' )
          ( matricula = '244TFV'    marca = 'Aston Martin'  modelo = 'HATCH'    color = 'VERDE'    motor = '1.0'     potencia = '480'  und_potencia = 'CV'  combustible = 'GASOLINA'   consumo = '4.20'   fecha_fabr = '20220503'    puertas = '3'   precio =
'85'    moneda = 'USD'    alquilado = 'X'     alq_desde = '20250301'     alq_hasta = '20250401' )
          ( matricula = '884GDG'    marca = 'Audi'          modelo = 'WRANGLER' color = 'MARRON'   motor = '4.0'     potencia = '580'  und_potencia = 'CV'  combustible = 'GASOLINA'   consumo = '4.20'   fecha_fabr = '20230503'    puertas = '3'   precio =
'85'    moneda = 'USD'    alquilado = 'X'     alq_desde = '20250401'     alq_hasta = '20250501' )
          ( matricula = '542YTU'    marca = 'Bugatti'       modelo = 'CLASE 1'  color = 'PLATA'    motor = '5.0'     potencia = '680'  und_potencia = 'CV'  combustible = 'GASOLINA'   consumo = '4.20'   fecha_fabr = '20240503'    puertas = '4'   precio =
'85'    moneda = 'USD'    alquilado = 'X'     alq_desde = '20250501'     alq_hasta = '20250601' )
          ( matricula = '123GDF'    marca = 'Ferrari'       modelo = 'CLASE 3'  color = 'NARANJA'  motor = '6.0'     potencia = '780'  und_potencia = 'CV'  combustible = 'GASOLINA'   consumo = '4.20'   fecha_fabr = '20250503'    puertas = '2'   precio =
'85'    moneda = 'USD'    alquilado = 'X'     alq_desde = '20250601'     alq_hasta = '20250701' )
          ( matricula = '154UHN'    marca = 'Ford'          modelo = 'BASIC'    color = 'ROJO'     motor = '1.0'     potencia = '280'  und_potencia = 'CV'  combustible = 'GASOLINA'   consumo = '4.20'   fecha_fabr = '20230603'    puertas = '3'   precio =
'85'    moneda = 'USD'    alquilado = 'X'     alq_desde = '20250701'     alq_hasta = '20250801' )
          ).
          delete from zrent_jr_cars.
          INSERT zrent_jr_cars from TABLE @lt_cars.

          SELECT * FROM zrent_jr_cars INto TABLE @lt_cars.
          out->write( sy-dbcnt ).
          out->write( 'ZRENT_JR_CARS data inserted successfully!!!' ).

**********************************************************************
          lt_customers = VALUE #(
          ( doc_id = '43243235'    matricula = '234DRE'     nombres = 'Sonia1'   apellidos = 'Morales1'     email = 'soni.morales1@gmail.com'     cntr_type = 'C0' )
          ( doc_id = '42462466'    matricula = '454KUT'     nombres = 'Sonia2'   apellidos = 'Morales2'     email = 'soni.morales2@gmail.com'     cntr_type = 'C1' )
          ( doc_id = '41346699'    matricula = '244TFV'     nombres = 'Sonia3'   apellidos = 'Morales3'     email = 'soni.morales3@gmail.com'     cntr_type = 'C2' )
          ( doc_id = '45677822'    matricula = '884GDG'     nombres = 'Sonia4'   apellidos = 'Morales4'     email = 'soni.morales4@gmail.com'     cntr_type = 'C3' )
          ( doc_id = '54546667'    matricula = '542YTU'     nombres = 'Sonia5'   apellidos = 'Morales5'     email = 'soni.morales5@gmail.com'     cntr_type = 'C4' )
          ).
          delete from ZRENT_JR_CUSTOME.
          INSERT ZRENT_JR_CUSTOME from TABLE @lt_customers.

          SELECT * FROM ZRENT_JR_CUSTOME INto TABLE @lt_customers.
          out->write( sy-dbcnt ).
          out->write( 'ZRENT_JR_CUSTOME data inserted successfully!!!' ).

    ENDMETHOD.
ENDCLASS.
