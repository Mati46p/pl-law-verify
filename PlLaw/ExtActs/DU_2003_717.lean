import PlLaw.Ext

/-! DU/2003/717: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_717
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/62" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1962/48" => .uchylony
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/492" => .uchylony
  | "DU/1994/415" => .uchylony
  | "DU/1994/96" => .uchylony
  | "DU/1995/243" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1996/145" => .uchylony
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/1079" => .obowiazujacy
  | "DU/1997/726" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1998/575" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1999/1150" => .uchylony
  | "DU/1999/1279" => .uchylony
  | "DU/1999/139" => .uchylony
  | "DU/1999/412" => .obowiazujacy
  | "DU/1999/778" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1086" => .uchylony
  | "DU/2000/1157" => .uchylony
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/295" => .uchylony
  | "DU/2000/543" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/679" => .uchylony
  | "DU/2000/838" => .uchylony
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/1079" => .uchylony
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1197" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/124" => .uchylony
  | "DU/2001/1363" => .uchylony
  | "DU/2001/1367" => .uchylony
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1382" => .obowiazujacy
  | "DU/2001/1407" => .obowiazujacy
  | "DU/2001/1441" => .uchylony
  | "DU/2001/1447" => .obowiazujacy
  | "DU/2001/1546" => .obowiazujacy
  | "DU/2001/1591" => .uchylony
  | "DU/2001/1623" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/1803" => .uchylony
  | "DU/2001/1804" => .uchylony
  | "DU/2001/320" => .obowiazujacy
  | "DU/2001/42" => .obowiazujacy
  | "DU/2001/473" => .uchylony
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/634" => .uchylony
  | "DU/2001/84" => .uchylony
  | "DU/2001/875" => .obowiazujacy
  | "DU/2002/1070" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1145" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1361" => .uchylony
  | "DU/2002/1682" => .obowiazujacy
  | "DU/2002/1806" => .obowiazujacy
  | "DU/2002/1816" => .obowiazujacy
  | "DU/2002/1826" => .uchylony
  | "DU/2002/1921" => .uchylony
  | "DU/2002/1957" => .obowiazujacy
  | "DU/2002/2022" => .uchylony
  | "DU/2002/2052" => .uchylony
  | "DU/2002/2058" => .obowiazujacy
  | "DU/2002/220" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/329" => .obowiazujacy
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2002/596" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | "DU/2003/15" => .obowiazujacy
  | "DU/2003/199" => .uchylony
  | "DU/2003/392" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/2001/627"⟩, ⟨17, "DU/2002/676"⟩, ⟨17, "DU/2002/1271"⟩, ⟨17, "DU/2002/1957"⟩, ⟨17, "DU/2003/392"⟩, ⟨18, "DU/2001/627"⟩, ⟨20, "DU/2001/1447"⟩, ⟨20, "DU/2001/1800"⟩, ⟨20, "DU/2002/253"⟩, ⟨20, "DU/2002/676"⟩, ⟨20, "DU/2002/1070"⟩, ⟨20, "DU/2002/1112"⟩, ⟨20, "DU/2002/1271"⟩, ⟨20, "DU/2002/1682"⟩, ⟨20, "DU/2002/2058"⟩, ⟨20, "DU/2003/15"⟩, ⟨20, "DU/1997/741"⟩, ⟨23, "DU/2000/1041"⟩, ⟨23, "DU/2000/1158"⟩, ⟨23, "DU/2001/497"⟩, ⟨23, "DU/2001/1085"⟩, ⟨23, "DU/2001/1197"⟩, ⟨23, "DU/2001/1800"⟩, ⟨23, "DU/2002/253"⟩, ⟨23, "DU/2002/596"⟩, ⟨26, "DU/2000/1268"⟩, ⟨26, "DU/2001/1189"⟩, ⟨26, "DU/1989/163"⟩, ⟨28, "DU/1997/741"⟩, ⟨46, "DU/2001/42"⟩, ⟨46, "DU/2002/221"⟩, ⟨46, "DU/2002/1271"⟩, ⟨96, "DU/1999/412"⟩, ⟨96, "DU/2002/1271"⟩, ⟨161, "DU/1999/412"⟩, ⟨214, "DU/1960/168"⟩, ⟨356, "DU/1960/168"⟩, ⟨370, "DU/1960/168"⟩, ⟨372, "DU/1960/168"⟩, ⟨373, "DU/1960/168"⟩, ⟨443, "DU/1960/168"⟩, ⟨452, "DU/2000/1268"⟩, ⟨452, "DU/1959/62"⟩, ⟨453, "DU/2000/1268"⟩, ⟨453, "DU/2002/253"⟩, ⟨454, "DU/1998/668"⟩, ⟨454, "DU/1998/756"⟩, ⟨454, "DU/1999/778"⟩, ⟨454, "DU/2000/136"⟩, ⟨454, "DU/2000/1268"⟩, ⟨454, "DU/2001/320"⟩, ⟨454, "DU/2001/1382"⟩, ⟨454, "DU/2001/1407"⟩, ⟨454, "DU/2002/329"⟩, ⟨454, "DU/2002/676"⟩, ⟨454, "DU/2002/1145"⟩, ⟨454, "DU/1985/49"⟩, ⟨455, "DU/2000/958"⟩, ⟨455, "DU/2001/1371"⟩, ⟨455, "DU/2002/253"⟩, ⟨455, "DU/2002/365"⟩, ⟨455, "DU/2002/554"⟩, ⟨455, "DU/2002/676"⟩, ⟨455, "DU/2002/804"⟩, ⟨455, "DU/2002/1816"⟩, ⟨455, "DU/1985/60"⟩, ⟨456, "DU/2002/220"⟩, ⟨456, "DU/2002/558"⟩, ⟨456, "DU/2002/1271"⟩, ⟨456, "DU/2002/1806"⟩, ⟨456, "DU/1990/95"⟩, ⟨457, "DU/1991/131"⟩, ⟨457, "DU/1995/31"⟩, ⟨457, "DU/1995/243"⟩, ⟨457, "DU/1997/726"⟩, ⟨457, "DU/1999/778"⟩, ⟨457, "DU/2000/1268"⟩, ⟨457, "DU/2000/1321"⟩, ⟨457, "DU/2001/1546"⟩, ⟨466, "DU/2000/958"⟩, ⟨466, "DU/2000/1268"⟩, ⟨466, "DU/2001/1189"⟩, ⟨466, "DU/2001/1623"⟩, ⟨466, "DU/2002/253"⟩, ⟨466, "DU/2002/1682"⟩, ⟨466, "DU/1991/444"⟩, ⟨469, "DU/2001/1085"⟩, ⟨469, "DU/2001/1189"⟩, ⟨469, "DU/2001/1623"⟩, ⟨469, "DU/2002/1112"⟩, ⟨470, "DU/1995/78"⟩, ⟨470, "DU/1997/370"⟩, ⟨470, "DU/1997/505"⟩, ⟨470, "DU/1997/1079"⟩, ⟨470, "DU/1998/668"⟩, ⟨470, "DU/2000/136"⟩, ⟨470, "DU/2000/1268"⟩, ⟨470, "DU/2001/875"⟩, ⟨470, "DU/2001/1085"⟩, ⟨477, "DU/1996/492"⟩, ⟨478, "DU/2001/1447"⟩, ⟨478, "DU/2001/1800"⟩, ⟨478, "DU/2002/253"⟩, ⟨478, "DU/2002/676"⟩, ⟨478, "DU/2002/1070"⟩, ⟨478, "DU/2002/1112"⟩, ⟨478, "DU/2002/1271"⟩, ⟨478, "DU/2002/1682"⟩, ⟨478, "DU/2002/2058"⟩, ⟨478, "DU/2003/15"⟩, ⟨478, "DU/1997/741"⟩, ⟨489, "DU/1999/412"⟩, ⟨489, "DU/2002/1271"⟩, ⟨490, "DU/2001/18"⟩, ⟨490, "DU/2001/1085"⟩, ⟨490, "DU/2001/1800"⟩, ⟨490, "DU/2002/676"⟩, ⟨490, "DU/2002/1145"⟩, ⟨491, "DU/2001/627"⟩, ⟨491, "DU/2002/676"⟩, ⟨491, "DU/2002/1271"⟩, ⟨491, "DU/2002/1957"⟩, ⟨491, "DU/2003/392"⟩, ⟨499, "DU/2002/1112"⟩, ⟨499, "DU/2002/1957"⟩, ⟨516, "DU/1999/412"⟩, ⟨516, "DU/2000/136"⟩, ⟨516, "DU/2000/1268"⟩, ⟨516, "DU/2001/42"⟩, ⟨516, "DU/2001/1085"⟩, ⟨516, "DU/2002/253"⟩, ⟨516, "DU/2002/1112"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨17, "DU/2001/1229"⟩, ⟨17, "DU/2002/984"⟩, ⟨20, "DU/2000/543"⟩, ⟨20, "DU/2002/984"⟩, ⟨23, "DU/2000/550"⟩, ⟨23, "DU/2002/1921"⟩, ⟨26, "DU/2000/1086"⟩, ⟨26, "DU/2001/1229"⟩, ⟨26, "DU/2001/1363"⟩, ⟨46, "DU/2002/2052"⟩, ⟨96, "DU/2002/984"⟩, ⟨452, "DU/2000/295"⟩, ⟨452, "DU/2002/984"⟩, ⟨453, "DU/1999/1150"⟩, ⟨453, "DU/2002/984"⟩, ⟨453, "DU/1962/48"⟩, ⟨454, "DU/1998/575"⟩, ⟨454, "DU/2001/84"⟩, ⟨454, "DU/2001/473"⟩, ⟨454, "DU/2001/634"⟩, ⟨454, "DU/2001/1367"⟩, ⟨455, "DU/2000/838"⟩, ⟨455, "DU/2002/984"⟩, ⟨455, "DU/2002/1826"⟩, ⟨456, "DU/2001/1591"⟩, ⟨456, "DU/2002/984"⟩, ⟨457, "DU/1994/96"⟩, ⟨457, "DU/1996/145"⟩, ⟨457, "DU/2001/1441"⟩, ⟨457, "DU/2002/1361"⟩, ⟨466, "DU/2000/679"⟩, ⟨466, "DU/2002/984"⟩, ⟨469, "DU/2001/1079"⟩, ⟨469, "DU/1991/492"⟩, ⟨470, "DU/2002/984"⟩, ⟨477, "DU/2003/199"⟩, ⟨478, "DU/2000/543"⟩, ⟨478, "DU/2002/984"⟩, ⟨489, "DU/2002/984"⟩, ⟨491, "DU/2001/1229"⟩, ⟨491, "DU/2002/984"⟩, ⟨499, "DU/2001/1229"⟩, ⟨499, "DU/2001/1803"⟩, ⟨499, "DU/2002/984"⟩, ⟨499, "DU/2002/2022"⟩, ⟨516, "DU/1999/139"⟩, ⟨516, "DU/1999/1279"⟩, ⟨516, "DU/2000/1157"⟩, ⟨516, "DU/2001/124"⟩, ⟨516, "DU/2001/1229"⟩, ⟨516, "DU/2001/1804"⟩, ⟨516, "DU/2002/984"⟩, ⟨516, "DU/1994/415"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_717
