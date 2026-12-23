import PlLaw.Ext

/-! DU/2001/1452: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1452
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1063" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1062" => .obowiazujacy
  | "DU/1999/1216" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/1256" => .obowiazujacy
  | "DU/1999/399" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/1999/95" => .uchylony
  | "DU/2000/1027" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/118" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1249" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/1316" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/483" => .obowiazujacy
  | "DU/2000/554" => .obowiazujacy
  | "DU/2000/649" => .obowiazujacy
  | "DU/2001/1069" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1084" => .obowiazujacy
  | "DU/2001/1149" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1195" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1450" => .uchylony
  | "DU/2001/166" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/475" => .uchylony
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/748" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1999/1255"⟩, ⟨0, "DU/2000/554"⟩, ⟨0, "DU/2001/1069"⟩, ⟨24, "DU/1997/602"⟩, ⟨24, "DU/1997/779"⟩, ⟨24, "DU/1997/1086"⟩, ⟨24, "DU/1998/668"⟩, ⟨24, "DU/1998/872"⟩, ⟨24, "DU/1999/1216"⟩, ⟨24, "DU/2000/136"⟩, ⟨24, "DU/2000/483"⟩, ⟨24, "DU/2000/649"⟩, ⟨24, "DU/2001/1149"⟩, ⟨24, "DU/2001/1189"⟩, ⟨24, "DU/2001/1194"⟩, ⟨24, "DU/2001/1353"⟩, ⟨24, "DU/2001/1371"⟩, ⟨24, "DU/2001/1444"⟩, ⟨25, "DU/1997/926"⟩, ⟨25, "DU/1997/1083"⟩, ⟨25, "DU/1998/668"⟩, ⟨25, "DU/1999/1062"⟩, ⟨25, "DU/2000/1037"⟩, ⟨25, "DU/2000/1268"⟩, ⟨25, "DU/2000/1315"⟩, ⟨25, "DU/2001/166"⟩, ⟨25, "DU/2001/459"⟩, ⟨25, "DU/2001/1189"⟩, ⟨25, "DU/2001/1368"⟩, ⟨28, "DU/1997/939"⟩, ⟨28, "DU/1998/1118"⟩, ⟨28, "DU/1999/399"⟩, ⟨28, "DU/2000/1027"⟩, ⟨28, "DU/2000/1037"⟩, ⟨28, "DU/2000/1252"⟩, ⟨28, "DU/2000/1316"⟩, ⟨28, "DU/2001/64"⟩, ⟨28, "DU/2001/1084"⟩, ⟨28, "DU/2001/1195"⟩, ⟨29, "DU/1998/887"⟩, ⟨29, "DU/1998/1118"⟩, ⟨29, "DU/1999/228"⟩, ⟨29, "DU/1999/636"⟩, ⟨29, "DU/1999/875"⟩, ⟨29, "DU/1999/1256"⟩, ⟨29, "DU/2000/118"⟩, ⟨29, "DU/2000/1041"⟩, ⟨29, "DU/2000/1104"⟩, ⟨29, "DU/2000/1249"⟩, ⟨29, "DU/2001/64"⟩, ⟨29, "DU/2001/459"⟩, ⟨29, "DU/2001/748"⟩, ⟨29, "DU/2001/1189"⟩, ⟨29, "DU/2001/1194"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1997/882"⟩, ⟨24, "DU/2001/298"⟩, ⟨25, "DU/1999/95"⟩, ⟨25, "DU/2000/1216"⟩, ⟨25, "DU/2001/475"⟩, ⟨28, "DU/1998/1063"⟩, ⟨28, "DU/1999/95"⟩, ⟨28, "DU/2000/1191"⟩, ⟨28, "DU/2000/1216"⟩, ⟨28, "DU/2001/1450"⟩, ⟨29, "DU/1999/802"⟩, ⟨29, "DU/2001/298"⟩, ⟨29, "DU/2001/1080"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1452
