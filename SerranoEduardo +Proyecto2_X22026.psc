Algoritmo Ejercicio_Proyecto2
	//UNIVERSIDAD ESTATAL A DISTANCIA 
	
	//VICERRECTORIA ACADEMICA
	
	//ESCUELA DE LAS CIENCIAS EXACTAS Y NATURALES
	
	//CATEDRA DESARROLLO DE SISTEMAS
	
	//DIPLOMADO EN INFORMATICA
	
	//Codigo:03071
	
	//Lógica para Computación
	
	//Estudiante: Eduardo Antonio Serrano Araya
	
	//Cedula: 208180823
	
	//II CUATRIMESTRE, 2026
	
	Definir nombre, respuestaCalculo, nuevoParticipante Como Caracter;
	Definir edad, sexo, tiempoMin, tiempoSeg, tiempoCent, espacio, totalParticipantes, totalParticipantesMasculinos, totalParticipantesFemeninos, totalParticipantes10k, totalParticipantes21k, totalParticipantes7k Como Entero;
	Definir totalHora, espacioxKm, velocidadkmh Como Real;
	
	nombre="";
	edad=0;
	sexo=0;
	respuestaCalculo="";
	tiempoMin=0;
	tiempoSeg=0;
	tiempoCent=0;
	nuevoParticipante="";
	totalParticipantes=0;
	totalParticipantesMasculinos=0;
	totalParticipantesFemeninos=0;
	totalParticipantes10k=0;
	totalParticipantes21k=0;
	totalParticipantes7k=0;
	
	Escribir"Inscripción a carrera atlética";
	Escribir"";
	
	Repetir
		Repetir
			Escribir"Digite el nombre del participante";
			Leer nombre;
			Si Longitud(nombre) = 0 entonces
				Escribir"Debe ingresar un nombre de participante.";
			FinSi
		Hasta Que Longitud(nombre) > 0
		
		Repetir
			Escribir "Ingrese el sexo (1=Masculino, 2=Femenino)";
			Leer sexo;
			Si sexo <> 1 Y sexo <> 2 Entonces
				Escribir "ERROR: Debe ingresar 1 o 2.";
			FinSi
		Hasta Que sexo = 1 O sexo = 2
		
		Repetir
			Escribir"Ingrese su edad";
			Leer edad;
			Si edad <= 0 Entonces
				Escribir"Debe ingresar una edad MAYOR a 0.";
			FinSi
		Hasta Que edad > 0
		
		Si edad > 0 Y edad < 20 Entonces
			Escribir"Usted fue asignado a la carrera de 10km.";
			Escribir"El costo de su inscripción será de $30.";
		SiNo
			Si edad >= 20 Y edad < 60 Entonces
				Escribir"Usted fue asignado a la carrera de 21km.";
				Escribir"El costo de su inscripción será de $40.";
			SiNo
				Escribir"Usted fue asignado a la carrera de 7km.";
				Escribir"El costo de su inscripción será de $25.";
			FinSi
		FinSi
		
		Repetir
			Escribir"";
			Escribir"¿Desea calcular la velocidad promedio de su última carrera? (S=Sí / N=No)";
			Leer respuestaCalculo;
			respuestaCalculo=mayusculas(respuestaCalculo);
			Si respuestaCalculo <> "S" Y respuestaCalculo <> "N" Entonces
				Escribir "ERROR: Debe ingresar S o N.";
			FinSi
		Hasta Que respuestaCalculo = "S" O respuestaCalculo = "N"
		
		
		Si respuestaCalculo = "S" Entonces
			Repetir
				Escribir"Ingrese su tiempo en minutos. (0-60)";
				Leer tiempoMin;
				Si tiempoMin < 0 O tiempoMin > 60 Entonces
					Escribir"Ingrese un valor entre 0 y 60."; 
				FinSi
			Hasta Que tiempoMin >= 0 Y tiempoMin <= 60
			Repetir
				Escribir"Ingrese su tiempo en segundos.0-3600)";
				Leer tiempoSeg;
				Si tiempoSeg < 0 O tiempoSeg > 3600 Entonces
					Escribir"Ingrese un valor entre 0 y 3600."; 
				FinSi
			Hasta Que  tiempoSeg >= 0 Y tiempoSeg <= 3600
			Repetir
				Escribir"Ingrese su tiempo en centésimas de segundo.(0-360000)";
				Leer tiempoCent;
				Si tiempoCent < 0 O tiempoCent > 360000 Entonces
					Escribir"Ingrese un valor entre 0 y 360000."; 
				FinSi
				Hasta Que tiempoCent >= 0 Y tiempoCent <= 3600000
			
			Escribir"Ingrese su espacio recorrido en metros";
			Leer espacio;
			totalHora=tiempoMin/60 + tiempoSeg/3600 + tiempoCent/360000;
			espacioxkm=espacio/1000;
			velocidadKmh=espacioxkm/totalHora;
		FinSi
		
		Escribir"Nombre del participante: ", nombre;
		Si sexo = 1 Entonces
			Escribir"Sexo: Masculino";
		SiNo
			Escribir"Sexo: Femenino";
		FinSi
		Escribir"Edad: ",edad;
		Si edad > 0 Y edad < 20 Entonces
			Escribir"Distancia de la carrera: 10km";
		SiNo
			Si edad >= 20 Y edad < 60 Entonces
				Escribir"Distancia de la carrera: 21km";
			SiNo
				Escribir"Distancia de la carrera: 7km";
			FinSi
		FinSi
		Si edad > 0 Y edad < 20 Entonces
			Escribir"Costo de la matrícula: $30";
		SiNo
			Si edad >= 20 Y edad < 60 Entonces
				Escribir"Costo de la matrícula: $40";
			SiNo
				Escribir"Costo de la matrícula: $25";
			FinSi
		FinSi
		Si respuestaCalculo = "S" Entonces
			Escribir"Velocidad promedio de la última carrera: ", velocidadKmh,"km/h";
		FinSi
		
		totalParticipantes=totalParticipantes + 1;
		
		Si sexo = 1 Entonces
			totalParticipantesMasculinos = totalParticipantesMasculinos + 1;
		FinSi
		
		Si sexo = 2 Entonces
			totalParticipantesFemeninos = totalParticipantesFemeninos + 1;
		FinSi
		
		Si edad >= 0 Y edad < 20 Entonces
			totalParticipantes10k = totalParticipantes10k + 1;
		FinSi
		
		Si edad >= 20 Y edad < 60 Entonces
			totalParticipantes21k = totalParticipantes21k + 1;
		FinSi
		
		Si edad >= 60 Entonces
			totalParticipantes7k = totalParticipantes7k + 1;
		FinSi
		
		Repetir
		Escribir"";
		Escribir"¿Desea inscribir a otro participante?(Si=S o No=N)";
		Leer nuevoParticipante;
		nuevoParticipante = Mayusculas(nuevoParticipante);
		Si nuevoParticipante <> "S" Y nuevoParticipante <> "N"  entonces
			Escribir"Debe ingresar S o N.";
		FinSi
		Hasta que nuevoParticipante = "N" O nuevoParticipante = "S"
		
	Hasta Que nuevoParticipante = "N"
	
	Escribir"==========Reporte Final==========";
	Escribir"Cantidad total de participantes: ", totalParticipantes;
	Escribir"Cantidad total de participantes masculinos: ", totalParticipantesMasculinos;
	Escribir"Cantidad total de participantes femeninos: ", totalParticipantesFemeninos;
	Escribir"Cantidad total de participantes en 10 km: ", totalParticipantes10k;
	Escribir"Cantidad total de participantes en 21 km: ", totalParticipantes21k;
	Escribir"Cantidad total de participantes en 7 km: ", totalParticipantes7k;
FinAlgoritmo
