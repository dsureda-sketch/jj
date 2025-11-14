from microbit import *
import music

# Pines de los semáforos de vehículos (MicroShield)
vehicle_red = pin0
vehicle_yellow = pin1
vehicle_green = pin2

# Pines de los semáforos peatonales 1
ped1_red = pin8
ped1_green = pin12

# Pines de los semáforos peatonales 2
ped2_red = pin13
ped2_green = pin14

# Funciones de sonido
def sound_vehicle_red():
    music.play(music.BADDY, wait=False)

def sound_vehicle_yellow():
    music.play(music.POWER_UP, wait=False)

def sound_vehicle_green():
    music.play(music.ENTERTAINER, wait=False)

def sound_ped_green():
    music.play(music.PRELUDE, wait=False)

def sound_ped_red():
    music.play(music.BA_DING, wait=False)

while True:
    # Fase 1: Vehículos rojo, peatones verde
    vehicle_red.write_digital(1)
    vehicle_yellow.write_digital(0)
    vehicle_green.write_digital(0)
    ped1_red.write_digital(0)
    ped1_green.write_digital(1)
    ped2_red.write_digital(0)
    ped2_green.write_digital(1)
    sound_vehicle_red()
    sound_ped_green()
    sleep(90000)  # 90 segundos para que los peatones crucen

    # Fase 2: Vehículos amarillo, peatones rojo
    vehicle_red.write_digital(0)
    vehicle_yellow.write_digital(1)
    vehicle_green.write_digital(0)
    ped1_red.write_digital(1)
    ped1_green.write_digital(0)
    ped2_red.write_digital(1)
    ped2_green.write_digital(0)
    sound_vehicle_yellow()
    sound_ped_red()
    sleep(10000)  # 10 segundos de advertencia amarilla

    # Fase 3: Vehículos verde, peatones rojo
    vehicle_red.write_digital(0)
    vehicle_yellow.write_digital(0)
    vehicle_green.write_digital(1)
    ped1_red.write_digital(1)
    ped1_green.write_digital(0)
    ped2_red.write_digital(1)
    ped2_green.write_digital(0)
    sound_vehicle_green()
    sound_ped_red()
    sleep(90000)  # 90 segundos para que los vehículos pasen
