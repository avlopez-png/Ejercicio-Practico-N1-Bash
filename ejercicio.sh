#script que mediante un menu logre acceder a diferentes opciones
#!/bin/bash
numero=0 
echo "--MENU DE OPCIONES--"
echo -e " 1) Crear Entorno \n 2) Correr Proceso \n 3) Listado de alumnos (ordenado por padron) \n 4) 10 notas mas altas del listado \n 5) Datos del usuario \n 6) Salir"
read -p "Introducir numero de opcion:" numero 
while [ "$numero" -gt 0 ] && [ "$numero" -lt 7 ]; do
	if [ ! -d "EPNro1" ] && [ "$numero" -ne 1 ]; then
		echo "El entorno no existe"
		echo "Primero debe ejecutar la opcion 1 y luego la 2 antes de poder realizar el resto de las opciones"
		read -p "Introducir numero de opcion:" numero
	elif [ "$numero" -eq 1 ]; then
		mkdir EPNro1
		cd EPNro1
		mkdir entrada | mkdir salida | mkdir procesado
		echo "El entorno fue creado"
		cd .. 
	elif [ "$numero" -eq 2 ]; then 
		echo -e "101,Ailen Rodriguez,cunnington@fi.uba.ar,9\n122332,Juan Lopez,jlopez@fi.uba.ar,8\n100998,Pedro Valdéz,pvaldez@fi.uba.ar,5" > EPNro1/entrada/alumno1.txt
		echo -e "102,Juan Gomez, gomezjuan@fi.uba.ar,7 \n89032,Carla Simone,csimone@fi.uba.ar,7\n77542,Franco Lomba,flomba@fi.uba.ar,10" > EPNro1/entrada/alumno2.txt
		echo -e "100223,Juana Pola,jpola@fi.uba.ar,4\n122435,Lucia Fernandez,lfernandez@fi.uba.ar,9" > EPNro1/entrada/alumno3.txt
		export FILENAME=archivo
		cat << 'SCRIPT' > EPNro1/consolidar.sh
#!/bin/bash
export FILENAME=archivo
cat EPNro1/entrada/* >> EPNro1/salida/$FILENAME.txt
mv EPNro1/entrada/* EPNro1/procesado/
SCRIPT
		chmod +x EPNro1/consolidar.sh #permiso (changemode +ejecucion)
		bash EPNro1/consolidar.sh & #lanzamos (& = para que el menu no quede trabado)
		echo "Proceso terminado" 
	elif [ "$numero" -gt 2 ] && [ "$numero" -lt 6 ]; then
		if [ -f "EPNro1/salida/$FILENAME.txt" ];then
			if [ "$numero" -eq 3 ]; then
				sort -n -t ',' -k 1 "EPNro1/salida/$FILENAME.txt"
				# ordenar numericamente, con datos separados por la coma, tiene que mirar la columna 1 
			elif [ "$numero" -eq 4 ]; then
				sort -nr -t ',' -k 4 "EPNro1/salida/$FILENAME.txt" | head -n 10 
				# ordena nr al reves (mayor a menor) y head corta las primeras 10 lineas 
			elif [ "$numero" -eq 5 ]; then
				read -p "Introducir numero de padron:" padron
				echo "Sus datos son:" | grep "$padron" "EPNro1/salida/$FILENAME.txt"
				# busca padron en archivo
			fi
		else
			echo "ERROR. El archivo no existe, debe correr la opcion 2"
		fi
	elif [ "$numero" -eq 6 ]; then
		echo "Programa terminado"
		pkill -f consolidar.sh #p para seleccionarlo por nombre y -f busca  en toda la linea de comandos (el SCRIPT tecnicamente se llama bash y puede que no lo come sin eso)
		exit 0
	else 
		echo "Numero no en las opciones."
	fi
	read -p "Introducir numero de opcion:" numero
done
