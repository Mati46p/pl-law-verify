import PlLaw.Ext

/-! DU/2001/1381: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1381
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/452" => .uchylony
  | "DU/1992/315" => .uchylony
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/682" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/1041" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/468" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1115" => .obowiazujacy
  | "DU/1998/1116" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/715" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/929" => .uchylony
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1236" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/255" => .uchylony
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/439" => .uchylony
  | "DU/1999/483" => .uchylony
  | "DU/1999/485" => .uchylony
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/700" => .uchylony
  | "DU/1999/729" => .obowiazujacy
  | "DU/1999/777" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/1999/935" => .uchylony
  | "DU/2000/1027" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1097" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1251" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1311" => .uchylony
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/230" => .uchylony
  | "DU/2000/28" => .uchylony
  | "DU/2000/356" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/69" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/1050" => .uchylony
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1082" => .uchylony
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1115" => .obowiazujacy
  | "DU/2001/1116" => .obowiazujacy
  | "DU/2001/1193" => .uchylony
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1207" => .uchylony
  | "DU/2001/1367" => .uchylony
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/1382" => .obowiazujacy
  | "DU/2001/45" => .obowiazujacy
  | "DU/2001/473" => .uchylony
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2001/509" => .obowiazujacy
  | "DU/2001/539" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | "DU/2001/969" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨34, "DU/2000/958"⟩, ⟨34, "DU/2000/1193"⟩, ⟨34, "DU/2001/509"⟩, ⟨34, "DU/2001/1115"⟩, ⟨84, "DU/1998/756"⟩, ⟨84, "DU/1998/887"⟩, ⟨84, "DU/1998/1116"⟩, ⟨84, "DU/1999/1255"⟩, ⟨84, "DU/2000/136"⟩, ⟨84, "DU/2000/1041"⟩, ⟨84, "DU/2001/64"⟩, ⟨84, "DU/2001/539"⟩, ⟨84, "DU/2001/961"⟩, ⟨84, "DU/2001/1382"⟩, ⟨92, "DU/1997/152"⟩, ⟨92, "DU/1997/554"⟩, ⟨92, "DU/1998/668"⟩, ⟨92, "DU/1998/1115"⟩, ⟨92, "DU/1999/636"⟩, ⟨92, "DU/1999/729"⟩, ⟨92, "DU/2000/136"⟩, ⟨92, "DU/2000/698"⟩, ⟨92, "DU/2000/1037"⟩, ⟨92, "DU/2000/1268"⟩, ⟨92, "DU/2001/969"⟩, ⟨381, "DU/1960/168"⟩, ⟨510, "DU/1994/591"⟩, ⟨510, "DU/1996/110"⟩, ⟨510, "DU/1997/661"⟩, ⟨510, "DU/1997/769"⟩, ⟨510, "DU/1997/1041"⟩, ⟨510, "DU/1998/668"⟩, ⟨510, "DU/1998/756"⟩, ⟨510, "DU/1998/1115"⟩, ⟨510, "DU/2000/136"⟩, ⟨510, "DU/2000/948"⟩, ⟨510, "DU/2000/1193"⟩, ⟨510, "DU/2000/1268"⟩, ⟨510, "DU/2001/45"⟩, ⟨510, "DU/2001/961"⟩, ⟨574, "DU/1993/211"⟩, ⟨574, "DU/1996/496"⟩, ⟨574, "DU/1997/554"⟩, ⟨574, "DU/1998/668"⟩, ⟨574, "DU/2000/356"⟩, ⟨574, "DU/2000/1027"⟩, ⟨604, "DU/1998/668"⟩, ⟨604, "DU/1998/715"⟩, ⟨604, "DU/2000/256"⟩, ⟨604, "DU/2001/1194"⟩, ⟨796, "DU/1991/179"⟩, ⟨796, "DU/1997/272"⟩, ⟨796, "DU/1997/770"⟩, ⟨796, "DU/1998/668"⟩, ⟨796, "DU/2000/1268"⟩, ⟨1033, "DU/1999/360"⟩, ⟨1033, "DU/1999/778"⟩, ⟨1033, "DU/1999/1255"⟩, ⟨1033, "DU/2000/69"⟩, ⟨1033, "DU/2000/136"⟩, ⟨1033, "DU/2000/1041"⟩, ⟨1033, "DU/2000/1315"⟩, ⟨1033, "DU/2001/497"⟩, ⟨1033, "DU/2001/961"⟩, ⟨1033, "DU/2001/1070"⟩, ⟨1033, "DU/2001/1116"⟩, ⟨1033, "DU/2001/1368"⟩, ⟨1065, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨34, "DU/1999/1178"⟩, ⟨34, "DU/2001/679"⟩, ⟨57, "DU/1999/1178"⟩, ⟨84, "DU/1997/153"⟩, ⟨84, "DU/1997/468"⟩, ⟨84, "DU/1998/929"⟩, ⟨84, "DU/1999/439"⟩, ⟨84, "DU/1999/483"⟩, ⟨84, "DU/1999/700"⟩, ⟨84, "DU/1999/777"⟩, ⟨84, "DU/1999/802"⟩, ⟨84, "DU/1999/1236"⟩, ⟨84, "DU/2000/230"⟩, ⟨84, "DU/2000/1311"⟩, ⟨84, "DU/2001/1050"⟩, ⟨92, "DU/2001/1207"⟩, ⟨449, "DU/1999/1178"⟩, ⟨510, "DU/1991/408"⟩, ⟨510, "DU/1992/315"⟩, ⟨510, "DU/1995/682"⟩, ⟨510, "DU/1999/255"⟩, ⟨510, "DU/1999/935"⟩, ⟨510, "DU/2000/28"⟩, ⟨510, "DU/2000/489"⟩, ⟨510, "DU/2001/1083"⟩, ⟨510, "DU/2001/1193"⟩, ⟨510, "DU/2001/1207"⟩, ⟨604, "DU/1997/468"⟩, ⟨604, "DU/2000/1097"⟩, ⟨604, "DU/2001/1367"⟩, ⟨647, "DU/2001/473"⟩, ⟨729, "DU/1999/1178"⟩, ⟨796, "DU/1991/452"⟩, ⟨882, "DU/1999/1178"⟩, ⟨918, "DU/1999/1178"⟩, ⟨1033, "DU/1998/1014"⟩, ⟨1033, "DU/1999/485"⟩, ⟨1033, "DU/2000/550"⟩, ⟨1033, "DU/2000/1251"⟩, ⟨1033, "DU/2001/499"⟩, ⟨1033, "DU/2001/1082"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1381
