# Computación en la nube

## 1. Concepto

1. Es tener un conjunto de recursos tecnológicos en otra región.
2. Es el aprovisionamiento de recursos tecnológicos bajo un esquema bajo demanda, a través de una red, normalmente Internet, bajo un esquema de pago por uso.

## 2. Modelos de servicios en la nube

- **IaaS (Infraestructura como servicio):** infraestructura tecnológica.
- **PaaS (Plataforma como servicio):** se administra la plataforma (ejemplo: base de datos), no el servidor. El usuario no se preocupa del servidor.
- **SaaS (Software como servicio):** es el software final para el usuario.

## 3. Modelos de implementación

### Nube pública

Desplegada en una región geográfica y se accede a ella mediante Internet.

### Soberanía de los datos

Hay políticas que no permiten que los datos salgan del país.

Consultar: la política que establezca que los datos no salgan de la región del Ecuador.

### Nube privada

Los datos están dentro del país y dentro de la propiedad de la empresa, accediendo mediante intranet.

### Nube híbrida

Datos confidenciales en la nube privada y el resto en la nube pública.

### Nube comunitaria

Conjunto de proveedores que se une para proveer servicios.

## 4. Ventajas de la computación en la nube

1. Sin inversión fuerte de capital: CAPEX (gasto de capital) pasa a OPEX (costo por operación).
2. Economía de escala: debido al uso masivo de todos sus clientes, se pueden reducir los costos.
3. Estimación de capacidad: cuando necesito más, compro más recursos; si no los necesito, los devuelvo. Esto ayuda a asumir estimaciones de capacidad.
4. Velocidad y agilidad: permite aumentar la velocidad y la agilidad.
5. Reducción de gastos directos: sin gasto directo en personal, seguridad y mantenimiento.
6. Escalabilidad mundial: permite escalar a nivel mundial.

## 5. Servicios de AWS

250 servicios divididos en categorías.

### Amazon Elastic Compute Cloud (EC2)

Ejemplo de IaaS.

Permite crear y administrar servidores virtuales, conocidos como instancias de EC2, sin necesidad de adquirir servidores físicos.

#### Tipo de instancia

Define el poder de procesamiento y la cantidad de memoria. Está conformado por la familia y el tamaño.

Ejemplo: `T2.medium`

#### Par de claves

Mecanismo criptográfico de autenticación para ingresar al servidor.

#### VPC

Es una red virtual privada de la nube.

Se puede crear subredes dentro de la VPC red principal.

#### Security Groups

Son firewalls virtuales que esta protegiendo las instancias.

- una instancia 1 security group.
- Siempre se crea una regla de entrada y salida en el puerto 22
- la regla de salida que es por defecto es una regla para el internet
- security group.- guarda los estados de la regla, cuando hay una regla de entrada hay por defecto la regla de salida, y viceversa, se conoco como statefull

#### AMI

AMI iamgen o plantilla para crear ec2

las imagenes por defecto tienen un sistema preconfigurado, se puede crear personalizadas

#### User data y cloud init

- User data.- mecanismo permite proporcionar instrucciones a una instancia durante su primera inicializacion.
- cloud init -> es archivo de log que registra los eventos del servicio del cloud init que es un demonio
- cloud outpot -> donde se revisa los errores que suceden en el user data
- user data ->

#### Tipos de interactuar con AWS

- Pagina web.
- Interfaz de linea de comandos (aws cli).- interactuar mediante comandos.
- SDK.- Conjunto de librerias a traves de funcionalidades accede a los servicios de AWS

#### Terraform

terrafor es un a herramienta decodigo para infraestructura como codigo, permite hacer el crud infraestructura mediante archvios de configuracion, el archivo principal se conoce como el archivo main, todos los archivod tienen extension .tf

**Beneficios**

- automatizacion.- un archivo declarativo, declaro el estado objetivo
- OUTPUTS.- lo que queiro imprimir en la consola especialmente los datos que no tengo.
- variables.- propiedades fijas o variables que quiero tener separadas.

### Almacenamiento en Amazon EC2

#### Almacenamiento persistente

Almacenamiento persistente.- Perdura en el tiempo

Dos servicio en AMAZON EC2

1. Amazon EBS elastic block storage.- servicio de almacenamiento por bloques. pertenece a una instancia a la vez

   - gp3 proposito general 3 generacion optimizado para escritura y lectura
   - gp2 proposito general 3 generacion optimizado para escritura y lectura
   - io1 input output de de primera generacion, tipos de volumenes de alto rendimiento utilizados para recursos de almacenamiento de base de datos.
   - io2 input output de 2 generacion

2. Amazon EFC Elastic file system.- Servicio administrado es decir amazon tiene el control de un gran porcentaje de ese recurso catalogo de un sistema de almacenamiento en red que permite varias instancias almacenen de manera compartida sobre este sistema de almacenamiento a traves del protocolo nfs. no pertenece a la instancia conectado por red a las distintas instancias.

   - Network punto de acceso a cada una de las zonas de disponibilidad

#### Almacenamiento no persistente o efímero

Almacenamiento no persistente o efimero.- NO Perdura en el tiempo solo cuando el proceso esta en ejecucion al apagar y prender el servicio no existe mas

### Balanceo de carga

EC2 servidor virtualq ue puede alojar aplicaciones web, en la nube el servicio de balanceo de carga el ELB (elastic load balancing)

ELB.- Balancea solicitudes o peticiones web hacia un grupo de destino, normalmente instancias ec2 funciones lambda, la alta disponibilidad es el objetivo del balanceador de carga.

pero si principal objetivo es distribuir el tráfico entrante de manera eficiente entre varios servidores para que ninguno se sature

#### Grupo objetivo o target group

es un grupo de los destinos a los cuales va a balancear el trafico.

#### Tipos de balanceadores

- Balanceador de capa 7.- permite hacer balanceo por ruta. especializado para aplicaciones web coon http, https
- Network load balancer.- trabajo a nivel de protocolos, direcciones ip y puertos
- Gateway load balancer.- especializado en distribuir trafico a dispositivos virtuales de red es de capa 3
