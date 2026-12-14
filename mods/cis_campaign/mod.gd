extends RefCounted
const ID_R = "cis_russia"
const ID_U = "cis_ukraine"
const MAP_DATA = "eNrt3e164ygMBWA5mU4Sp9vq/q922/RjnMTYCARIcPTsj502aVreAwbsOERj1hSqOi9b+I+IL/BXbA/t14K/Z/7QS8b/HvD3z//8qvBv5U9m/Cf4j+M/wd+Efyv+lgMA/Gs1Bfxt+5Mt/0oBgH/77r86AZg2f4BaAMBvwH+3/4efA3/ni/9gV49crcC/UC800v33ngj/Ur2wkb+kd+cHAP5VmiL6dZdfjfODv31/Of8U3bMJ/tb9Y1/24ctThcL8r3xTJPJXCQD8SzfFlMIP/14OALHtv/Z1+LsfARL5dTZ34C80qc0fDADBv00GKvM3PwDQwFW8QWQC+ps7tfz5s3oZAyrzx+30m/XnReEYkMKvdy6/vD/vFAJACZotA6DK7y0CRY+KKQa2/TmusBBM9ifL/hxdSECqP9n1Z1E5XxC2OgBUD0Ahfq8JqL769+LPCQV/+xOAgvzDJ6Aff+j3ugLE4G9qALCy/rtjhH6tHWAb/pxdoPdyBqAAPgIg9bTjz1oF+wT/xud/WLOA78uftWvZCN14duvPXCgAXV1mJtw0FSK0u/6Di9Td39TdcN6RPxcq6utKU/H2mcy/2fV/pfg7u9ZYvIc6+ej/lfQ7DsDk2b+avv8EJJ1IsX0BeFX9rgMwJc8DOvOv8K4Dqxs6mc/qwb/Yew8cB2AQ/xpvQTC/pZvwpE78q1yE7mBPP3viMJy/qwRMXQXAiH+jBEwx3Ak2eQGYRvRvkICI1316QPofE//wQf2nNsN4xGOSaJIDMI3qXzEBk4Q/cYcmNQAD+0d/6oXaFE50sjfvjzG5C2CMPzIBWYNF0q59okzCzsE0uL/syorM5Zuoe+b9LTYvA2CfAUicNmTp5P0xRs8Cs8kATGLJpMuxKs25RvGvmQB5ZFqOuaI7QXo+/zdVS0Duw80V9eDPU7UESB49TY78ybN/vQBEP3jyUZ34VzsGRD54csfv9fxf3QDkn3Ox60++/asEIOKxE/j9+0+pR/9p8urv/PjPJbtG5Cb+NIG/h/lflC/44e/av+Gv7oB/KP/Ju/9UxZ968m/5i3v1J0z9TfpP8Hey8i/iP1XzJ/iP7b8RAPCP4B8MgFt+//7cxr/xhyjCP9Y//yr6jU2AyV81H7Zqrv/S/lTfV/XYXfk3WP/rvJGyH38Dfwo3CwDJPh695+7f8FeovP+fcT+dpy/10/278mdph5YeH8Fv218cgO33ZoRO+E0d1Ij+kRd07X1z6qXa/iVsJgAbG7rmWq2fanP9p+zWDlBq70+iG0XnLOugb83/l0LxLAD4nfjfYdQfACDU0v/Zo3L/B1BL/zWRmv7gaeofUKnmDx2T/qTAP4HfvD/Bf2R/SvafdPwRgJb+BP+R/Sndf9LyRwBs+lMB/wn+lvyp8PC/doYPAfDgr/QOgLhP4oCPNX+tt4B0+E6uAfz13gIUeTNvAFnyV3wPWOSlXwAyNP/XfBNg1M3cwGPJn4v5r9/LFTim/HXfBYxpnjP/sleAAsL4/E//NgAIgF3/XH75IhAShvyz9aPvAwJ/g/4K/PH3gYG/NX8Nfsl9gOBvyr82/xT58WioKv4q/NLbgMHfir8OP6NhffqDf2R/UuKHv0t/NX74e/Qn+I/sr8iPAPjzV+VHALz5K/MjAa78SZ8fAfDjT0X8EQAn/oX4EQAf/lTMHwGw709U0B8JsF6F+eEPf5Q7f/DDH/7wBz/84Y/5H/zhD374g38Qf5z+gT/44Q9++IN/QH+CP/zBD3/wwx/88Ac//MEPf/DDH/zY/wE//MEPf/DDH/7wB//w/mjNof3RmEP7oy272v8h8I/tT+AfoLI+6Xdx8xi0pFP/5ADgE5z68E8KAD6tvR9/cQBCj0Vr+vRnkf/Gg9GcPv3jA0Dbhfbsrf9TPD4C0KM/RduDv8P5n6jQnCP7ozH7W/+DH/7gh/99/Xcr8Hfhn0L/U+Afyv+/YKEhvfor4CMA/fv/9x/8eywdffCP7Y92hD9qWH8049D+aEX4o4b1RyN270/whz/8x/VHAAb3J/iP7f8ZAIL/uP7hQQCtOIg/xn/4wx/+CMDA/m/wH9j/7bPgP6b/22/Bf2z/N/CP4P8BHfB/g3///jfogP+/BKAR+/T/Zg7x/wQAbdin/y9z0P+70Ig9+r9F+yMAffu/7fkjAP35v0n8EYCu/d/gP5r/gy/8x/bfK7Qj/FH9+L/BH/7whz/84Y8AwB/+8Ic//N/eEYBh/N+X9fMv+A/i/x4o+I/g/75Ra/7HI9qyH//3nXrW/yy05ij+72v8SMA4/u9r+kjAOP7v6/zwH8X/OwHHx5ompGAM//cVfYwDXfjHBeC4WWjb3v13AoAEwB8Ff9RXneE/NP9XwX9ofmsZCH6YK/xL6ZuKwOYn+Wbpw3+D367//bdz+OEf5rfq//yAZH3wB/Gt+q8+IpUf/iF7SwFg+Ne3t+TPi08Aj+aP8j8C34c/i7s//LPs3fsfjwhAHj/8x+Y35b+ouAAcEYBM/ugAnOv6rxT8ten/+e8lofg4wSxPwDG+QL/lvzsWnG34cyr/EfJh/92jQY15gtj/KCzIp84Hznb8OZm/ywCci1TgNSz5H4/wL8V/Dr2GBf9jeoE/wb/aVgH8DXb/intF5f17S0D57l9zs7CGf18JKO1fd7e4jj8CEOtf+3RBJf8j/LW3B6r6YwBoHQD4YwBo6M/g73IAKO1/ux1Ib3sAHQ0Ahf1x7gf+CIDhAMDfzfjv0R9nf40HAP5u9OE/OH+JABRf/sO/A3/s/PQagOJ7f/CHP/zNBqDy+H+A/mD+twAcDh//fRX4TQWglv+hB//zqP4ZAfgUPxy6CMAZ/kL61QK/oQAU9D/Avzf/hWIyPwJgKQAi/0fIwfynwf1XKN35ZzZgdwEQ+Ac0xf4Gui6WgEL/w259kVvt/npt2FkAWC0Ah+PBrL9mG8J/bxi4jQOW/JVbsacAaPtHlJ1pu/ezQOd6/o4DUKAj2QiAxkDQwr9uCEqMpCb8VQ4FzfwPJvjTGtDGFFBlLsCdDwAJs6n9dJjwX/0VxXngvgeAhOl0xPBgYg/g+VdMGdH69k9YUEUcH87makr+fEnu+QAgX1JJv2WzfPgfLPEvp9SSb3kPQMf9P+eQuj2+wt9BAM4jl4f5X+EEwN++f4kEnOEvCEBb/X8J0EuCw/m6ef9DyZq+3yCgfIHX+YwEuPDXPRb4XLA1C4Ah/oPerA/+sQkwxK8SAKcL9mYBMOV/0Fv1wT/K3xZ/fgpALgoAm/TPSADEA/6rUbDKnxwBgIfPXNhe++kkAN7xxwI2zp+SACBH+zvgP4C/mD/Df+AAcOvTfvBv5s+ygn9PAWBxeZr+IQDbxSkF/5H5D+j/8Mf+D/jR/Qf0P6D7o/uj+2PuD3/4Y/cH/PAfBj/W/88f+PeIHxWAP18F/z79OY7fRgBAre+/EYDP7/4pGgAMAO39edN/EQD9CGABaMR/NQTf3/5TLgHwt+G/Ohj8fqlcALABbML/+Whw9xVT/giAuv/WcFAoAHj/l13/51L3x11/hvbHvZ98+SuvAXHzr6H9cfM3d/6qAcDd/9zxq84A4O/Pnw36T6NqN+DX9ieCf05vr82vGYAPfFLxn8Ye7V3600/BX+FoX4//LgDZ+Dr8z/4fPxizPbP+yvpP/l8/G/w2A6Cu/+j/+/N//gl/QzMAff0Hf3oq+FfZA6Imff/Bn9YK/qX7/62ZY+d82vzTDj+Bv6z/dzPH85fp/xQq+Ov7HxYBoN0APJuojwBE8K/n//2OkEOU/yqKbgCI4F+3/6/xCvjh36H/egSofABoMH82MP6Hfb9P71Xs//Bv57/a5F+nd2v5E/zr+kcf3utM/+Dfzn/v6A7/vvg5qvsvA9CaH/4F/fcn96X9ieDfzD9mbVeSn2IK/nX9d5Gq6sNfOwDb/BFOdfnj/C8X8IvvExN7aP/5ltXuf7kV+CV3iuGDeGZXmf/7pGCkvpcAsJlK8q+96bvnf1kW+EUl3dmtt+6Lbc3LQwE/3z+sXK/7p+nbTgCbq3D7B8HsnPK7BAr4+fwbewBG/C/hgn4+P4WpbJzyufgJgEn7HX4qvftT0v8C/6y+f49cZPefivpf4J/pX/rsT2F/Uwnw7F/o2k8q7o8AaAz/RGUCsA2v4n+Bf4b/l7BkgagUgNSNP8sBcOlPu6O0dX8EIMufBGsEvQBo+l/gX9SfGg4A8Dfg3zAAF08B6NafSi0BlPwRgML+zQIAfxP8RQKg6H+Bf2F/gr+7AJD/AeCCAcCIP/nzrx+LjvnTA1DF/xJ4CvybByBnBXARBaD9caFnfqKXlxe7/iYmBl3zf/onRKCt/wX+2gEQZqCx/2VIf6KyARCEoOj1P6UDcL36DEAN/8gINPe/ZOh/FvyzEpBzAeClaQCuV2kAuud/TkDRtwBdmgbgepUlgHkEf+kQkHMRcFP/67JWvzDS4j85ADlXgdvxD5bJzT+qG4CXUrd+q+x/36+vV1ECxuEXBiDj5j9V/R979FUWgJH8VwMQzIGm/zzPhfyfRK+yAGjROfXfGAkU/ec5KQDyw73IXzEApBGABv6bx4LkAKzyJyRAbbZXw5+c+78U85/nxACU9r9FQO/QPdwAcJb6z+b8r1fFqdtoA8APwqds2H++K2v+qlP3zvyjbgTzAxvyn+fkAMScaOrJn335L/DvA7DFr+h/e4wJ/l+42v7Sp7y8KB4Bvv2JHgOwxa/nf1HwZ4/+OZkRBmDH/6ZPTwHY0NebAirwl9i6K+2fN2q87JbkMoAf/pD/XNDfFL+WPyfoiwKwy386nST+dOc/3/vPBf3z+Utt3Rf0z584RPDfB+C09dPa+V+y/dmfv8LMMab/L/0//hXj/xAARf9LGf6Cp+6KHQA0po5fyBw7AJxs+pvjVzv+bziqTh7jAnD7/5PEf9ae/102tpft8Cv6hxw1Vg+Lx8b4n/b8aabVAaCs/7/v9enPify7Abh77BP7cwBOuwGYaTUAl5ITwOU3vz2FSWDj/pzIL5s+PPV6Jf95t/T8L9/8sgA48H+QVJg/PD/yF//v37+nxwCc/vFvBGCm5wBIKsH/4dtf+qIAMNsf/3OuLImfPtzov+r0m4DTc8WtLQoF4CEJwW+3otf2VzyNsHdx2t+/D/6BcuG/l4BKl+4a2EOIvh71b/MAiP03H9GMnxMm6lvDdq0rzmMDUKz/zxn+r6+SAFTylx6gy3T/FP+kAMxzHr94APiH/+rTPzQvI6f+91cAlPZf4K/4X+37h+bl1Nz/lOq/uAKotP89/6sZfsHxf92/DX+8/0nzmJ+zHbzR/a8N/TMHADLvH4hAC/9A9w+p1/HfvQKQtgaA+vLC438gALMd/xadfi0Au/4rnb2B/Ip/QgDmFgF4XQtAa/09/9BU72er3wD/fgBM+L+u+bfn591LNEMDQDP+pwA0OPxn+X9U6Oxf/bbcv0RX4fxuqxlAsel/pn+r6b54BRBa6zXmv0vAqYn/nOB/vRrjp90tgMVczxT/IgBpJwAq+/9zD/s36Py7+7epF3bXC8Cpkf+c0P2b7vXs6gr92YZ/q/4vCsBrf/7M9gNQ1n/W9b/CX1in004ACvvPssm/dX9RANiQ/1+5/zzXDMCd/6vV8Z9YEAAb/isBuH25TvffD8Drehn1FwwAbMT/9HAMWHy9iv+c5L+WADbqbz4Abf3nNP9lAr7+7cyfTPrfDQzt/V8360fejr/jAWDJH+FfJwCvgjLrTy4GACF/nQC48xfdp8lUABb8cf4IQJw/Gd8C+vUX8ldaBHbsb2YGcPPndv7JawB7/uRs/P/dBXraFqCK/jP8mybgjp+j3/s3m1oE2PCPDwBbrRb+M/z9BWCeayTA8ASQcgLAtgNQ3X9WWATa9Gdn/I3851h/tpKAnHt1s/EANPCfY/2tBCB+YHfmzydu4b+egFVhZ/7si59j7is7F6ldf+7Cn+AfGwBv/jSw/8cT1ROw6uve338A1vlZIwIj+FNP/g/P1fQP+LrxJ5dbAHn+uQmI8Gc3/rcv9O2/8vRW/q8G/YmYeg7A6tPL+LMD/+iPauzaPy0A/Oj/2rG/8wBs86cF4OtZq/73P/wV/q0jsMOfFIGv50j9l/+Ef60ERPiLI/D1jH1+bn3t92bbRA+hrgMQgS8NwPJ5C3/e9Gf4N/kro/QlAXh84o//JzcH/Rn+Fg5z2QFYe2YY2Id/1wOAqn/gqUFfA/wxK/ueBwDWDID4l2quP45//u51IX+zU+P4TTR2mQDp0wv4c3P+qJV9J/7LPyXluQX8be+OlfNvGprklx7Nn2IPAKtB2L2WPA+jQQ3nT0J/WvvB2y/qqrH64+cYUEoJwAYxefXfTkGP/uKK6OPO+eEvnjPAfxx/2ltrU6f+DH8KXSgYfLF+/Bn+OdMF7/4M/1EC0BM//DX8meE/TgD6wYd/vj/DH/79+zP41wMwij8rkjv35374Bf5cgt+nPw/pzxo54B74FwkYxF9h2rj6VHYdAPZfifO0hBnh6gsyys/6L2sMCDwLAq7W/2nP3HhBCPja/8kfOeDv3T9rlwf937V/7i4fwX9A//BbSSAwkH8n+//wTwsAwX9Y/57O/8Ef/PCHP/zhD3/wwx/+8Ac//OHvrf4HrL4tWw=="
const NAMES = ["Россия", "Украина", "Беларусь", "Молдова", "Грузия", "Армения", "Азербайджан", "Казахстан", "Узбекистан", "Туркменистан", "Кыргызстан", "Таджикистан", "Эстония", "Латвия", "Литва"]
const CAPITALS = [[37.62, 55.75], [30.52, 50.45], [27.56, 53.9], [28.86, 47.0], [44.8, 41.72], [44.51, 40.18], [49.87, 40.4], [71.43, 51.17], [69.24, 41.3], [58.38, 37.96], [74.61, 42.87], [68.78, 38.56], [24.75, 59.44], [24.1, 56.95], [25.28, 54.69]]
const CITY_NAMES = ["Москва","Киев","Минск","Кишинёв","Тбилиси","Ереван","Баку","Астана","Ташкент","Ашхабад","Бишкек","Душанбе","Таллин","Рига","Вильнюс"]
var raster: PackedByteArray
var manager: Node
var main_ref: Node
var world_ref: Node
var timer := 0.0
var scan := 0
var profile := 0
var saved_settings := {}
var tracked: Array = []
var roster: Array = []
var tick_time := 0.0

func init_mod(mm: Node) -> void:
 manager = mm
 raster = Marshalls.base64_to_raw(MAP_DATA).decompress(512*512, FileAccess.COMPRESSION_DEFLATE)
 for choice in [ID_R,ID_U]:
  mm.register_map_type({"id":choice,"name":"СНГ · " + ("РОССИЯ" if choice==ID_R else "УКРАИНА"),"hint":"15 стран · регион 18–90° в.д. · одиночный сценарий","icon":"map_t_pangaea","land_percent":80,"generator":_generate})
 mm.register_hook("on_setup_menu",_setup)
 mm.register_hook("on_world_started",_start)
 mm.register_hook("on_match_tick",_tick)

func cleanup_mod(mm: Node) -> void:
 mm.unregister_hook("on_setup_menu",_setup)
 mm.unregister_hook("on_world_started",_start)
 mm.unregister_hook("on_match_tick",_tick)
 mm.unregister_map_type(ID_R)
 mm.unregister_map_type(ID_U)
 for item in tracked:
  if is_instance_valid(item[0]) and item[0].get(item[1])==item[3]:item[0].set(item[1],item[2])

 tracked.clear()
 main_ref=null
 world_ref=null

func _chosen() -> int:
 var i := GameConfig.map_type-4
 var maps: Array = manager.get_custom_map_types()
 if i<0 or i>=maps.size():return -1
 var id: String = maps[i].id
 return 0 if id==ID_R else (1 if id==ID_U else -1)

func _setup(menus: Node, vb: VBoxContainer) -> void:
 if _chosen()<0:return
 menus._selector(vb,"ПРОФИЛЬ СНГ",["МОБИЛЬНЫЙ · 512","БАЛАНС · 1024"],func():return profile,func(i):profile=i;GameConfig.size_i=i,100.0,"si_size")
 menus._label(vb,"Россия и Украина выбираются в типе карты. 15 стран. Границы и столицы упрощены для игрового масштаба. Рекомендуется 512 на телефоне.",10,UiKit.MUTED)
 GameConfig.size_i=profile
 GameConfig.bots=0

func _generate(data: RefCounted,_settings: Resource) -> void:
 var w: int=data.w
 var h: int=data.h
 var b := PackedByteArray()
 b.resize(w*h)
 for y in h:
  var ry: int=mini(511,y*512/h)
  for x in w:
   var label: int=raster[ry*512+mini(511,x*512/w)]
   var biome := Biome.OCEAN
   if label>0:
    biome=Biome.GRASS
    if y<h/3:biome=Biome.PINE if (x+y)%11==0 else Biome.STEPPE
    elif x>w/2 and y>h*2/3:biome=Biome.STEPPE
    elif (x*7+y*13)%31==0:biome=Biome.FOREST
   b[y*w+x]=biome
 data.biome=b

func _point(lon: float,lat: float,w: int) -> Vector2i:
 return Vector2i(roundi((lon-18)/72*(w-1)),roundi((73-lat)/39*(w-1)))

func _start(main: Node,w: Node) -> void:
 var pick:=_chosen()
 if pick<0 or main.net.in_match:return
 if not w.countries.is_empty():
  if w.player!=null and w.player.name in NAMES:
   main_ref=main
   world_ref=w
   roster=w.countries
  return
 main_ref=main
 world_ref=w
 w.time_scale=0.0
 var countries: Array=[]
 for i in NAMES.size():
  var c: Country=w.create_country(i==pick)
  c.name=NAMES[i]
  if i==0:w.apply_flag(c,FlagMaker.encode({"l":2,"c":[0,7,4],"e":0}),false)
  elif i==1:w.apply_flag(c,FlagMaker.encode({"l":1,"c":[7,2,2],"e":0}),false)
  c.money=12000
  c.metal=160
  c.food=220
  c.fuel=160
  countries.append(c)
 # raster labels are projected directly, so borders do not require per-country floods
 var own: PackedByteArray=w.data.owners
 for y in w.data.h:
  for x in w.data.w:
   var label: int=raster[int(y*512/w.data.h)*512+mini(511,x*512/w.data.w)]
   if label>0 and label<=countries.size():own[y*w.data.w+x]=countries[label-1].id
 w.data.owners=own
 roster=countries
 for i in countries.size():
  var c: Country=countries[i]
  var center:=_point(CAPITALS[i][0],CAPITALS[i][1],w.data.w)
  var city: City=null
  # Small states may need an inland alternate because capital artwork is larger than the country at this scale.
  for radius in range(0,35,3):
   if city!=null:break
   for angle in range(0,360,45):
    var p:=center+Vector2i((Vector2.RIGHT.rotated(deg_to_rad(angle))*radius).round())
    if not w.data.inside(p.x,p.y):continue
    if w.data.get_owner_id(p.x,p.y)!=c.id:continue
    if not w.can_found_city(p,City.Kind.CAPITAL,true).ok:continue
    city=w.found_city(p,c,City.Kind.CAPITAL)
    if city!=null:break
  if city==null:
   # Compact city artwork for small coastal states, retaining capital status.
   for radius in range(0,40,4):
    if city!=null:break
    for angle in range(0,360,30):
     var q:=center+Vector2i((Vector2.RIGHT.rotated(deg_to_rad(angle))*radius).round())
     if not w.data.inside(q.x,q.y) or w.data.get_owner_id(q.x,q.y)!=c.id:continue
     var plan: Dictionary=CityGen.plan(w.data,w.atlas,q,City.Kind.VILLAGE,742+i)
     if plan.get("ok",false):
      city=w.found_city(q,c,City.Kind.CAPITAL,plan)
      if city!=null:break
  if city==null:
   c.eliminated=true
   w.session.free_land(c.id)
   continue
  city.name=CITY_NAMES[i]
  city.claim_done=true
  city.frontier.clear()
  city.visited.clear()
  w.mil.capital_plant(c,city)
  c.doctrine_fpv=true
 w.data.owners_dirty=true
 w._flush_territory()
 w._update_territory_colors()
 if w.player==null or w.player.capital_id<0:
  w.message.emit("Не удалось разместить столицу. Выберите карту 1024.")
  return
 main._set_mode(0)
 main.cam.center_on(Vector2(w.cities[w.player.capital_id].center*GameWorld.CELL))
 w.session.start()
 _limits()
 main._apply_speed()
 main.hud.refresh()
 main.hud.show_toast("СНГ · "+w.player.name+" · стран "+str(w.countries.size()))

func _limits() -> void:
 # Per-facility production stops after capacity is reached, instead of deleting existing units.
 if world_ref==null:return
 for i in range(tracked.size()-1,-1,-1):
  var old=tracked[i]
  if not is_instance_valid(old[0]):tracked.remove_at(i);continue
  var f: Facility=old[0]
  if f.kind==Facility.Kind.BARRACKS and world_ref.army.count_units(f.country_id)<(14 if profile==0 else 26):
   f.halted=old[2]
   tracked.remove_at(i)
 for f: Facility in world_ref.mil.facilities:
  if f.country_id==world_ref.player.id:continue
  var country: Country=world_ref.country_by_id(f.country_id)
  if country==null or country.eliminated:continue
  var stop: bool=false
  if f.kind==Facility.Kind.BARRACKS:stop=world_ref.army.count_units(f.country_id)>=(18 if profile==0 else 30)
  elif f.kind==Facility.Kind.DRONE_FACTORY or f.kind==Facility.Kind.MISSILE_FACTORY:stop=world_ref.mil.facilities.size()>=(180 if profile==0 else 300)
  if stop and not f.halted:
   tracked.append([f,"halted",f.halted,true])
   f.halted=true

func _tick(main: Node,w: Node,delta: float) -> void:
 if w!=world_ref or main.in_menu:return
 timer+=delta
 if timer<3.0:return
 timer=0.0
 _limits()
