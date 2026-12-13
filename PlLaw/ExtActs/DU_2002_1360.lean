import PlLaw.Ext

/-! DU/2002/1360: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1360
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1928/343" => .uchylony
  | "DU/1934/977" => .obowiazujacy
  | "DU/1939/342" => .uchylony
  | "DU/1946/44" => .uchylony
  | "DU/1949/311" => .uchylony
  | "DU/1970/245" => .uchylony
  | "DU/1981/23" => .uchylony
  | "DU/1993/250" => .uchylony
  | "DU/1994/96" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/726" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/885" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/776" => .uchylony
  | "DU/2000/1157" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2000/179" => .uchylony
  | "DU/2000/489" => .uchylony
  | "DU/2000/852" => .uchylony
  | "DU/2000/991" => .uchylony
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1321" => .uchylony
  | "DU/2001/1362" => .uchylony
  | "DU/2001/1380" => .uchylony
  | "DU/2001/1405" => .obowiazujacy
  | "DU/2001/1408" => .uchylony
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/1802" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/473" => .uchylony
  | "DU/2001/636" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1102" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1145" => .obowiazujacy
  | "DU/2002/1264" => .uchylony
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1286" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨137, "DU/2001/636"⟩, ⟨137, "DU/2001/1800"⟩, ⟨137, "DU/2002/1286"⟩, ⟨137, "DU/2002/1360"⟩, ⟨306, "DU/2001/1405"⟩, ⟨306, "DU/2001/1800"⟩, ⟨307, "DU/1996/496"⟩, ⟨307, "DU/1997/554"⟩, ⟨307, "DU/1997/726"⟩, ⟨307, "DU/1998/668"⟩, ⟨307, "DU/2000/1268"⟩, ⟨307, "DU/2001/1190"⟩, ⟨307, "DU/2001/1800"⟩, ⟨307, "DU/2002/1007"⟩, ⟨307, "DU/2002/1271"⟩, ⟨312, "DU/2002/1271"⟩, ⟨313, "DU/2001/636"⟩, ⟨313, "DU/2002/676"⟩, ⟨316, "DU/2001/1800"⟩, ⟨316, "DU/2002/253"⟩, ⟨316, "DU/2002/676"⟩, ⟨338, "DU/2001/25"⟩, ⟨338, "DU/2001/1189"⟩, ⟨347, "DU/2001/1189"⟩, ⟨347, "DU/2001/1800"⟩, ⟨347, "DU/2002/1102"⟩, ⟨348, "DU/2001/44"⟩, ⟨348, "DU/2001/1802"⟩, ⟨348, "DU/2002/1145"⟩, ⟨349, "DU/2001/636"⟩, ⟨349, "DU/2001/1800"⟩, ⟨349, "DU/2002/1286"⟩, ⟨358, "DU/1997/661"⟩, ⟨358, "DU/1997/770"⟩, ⟨358, "DU/2001/1194"⟩, ⟨358, "DU/2002/1112"⟩, ⟨358, "DU/2002/1145"⟩, ⟨358, "DU/2001/636"⟩, ⟨358, "DU/2002/676"⟩, ⟨358, "DU/2002/1360"⟩, ⟨366, "DU/1934/977"⟩, ⟨368, "DU/2001/636"⟩, ⟨368, "DU/2002/676"⟩, ⟨368, "DU/2002/1360"⟩, ⟨369, "DU/1997/661"⟩, ⟨369, "DU/1997/770"⟩, ⟨369, "DU/2001/1194"⟩, ⟨369, "DU/2002/1112"⟩, ⟨369, "DU/2002/1145"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2001/1380"⟩, ⟨8, "DU/2002/1264"⟩, ⟨306, "DU/2001/1362"⟩, ⟨306, "DU/1981/23"⟩, ⟨307, "DU/1994/96"⟩, ⟨307, "DU/1997/885"⟩, ⟨307, "DU/2000/1157"⟩, ⟨307, "DU/2001/1229"⟩, ⟨307, "DU/2002/984"⟩, ⟨312, "DU/2000/179"⟩, ⟨313, "DU/2000/489"⟩, ⟨316, "DU/2000/852"⟩, ⟨316, "DU/2001/1321"⟩, ⟨347, "DU/2000/1319"⟩, ⟨358, "DU/1993/250"⟩, ⟨358, "DU/1994/96"⟩, ⟨358, "DU/1999/776"⟩, ⟨358, "DU/2000/489"⟩, ⟨358, "DU/2000/991"⟩, ⟨366, "DU/1928/343"⟩, ⟨366, "DU/1939/342"⟩, ⟨366, "DU/1946/44"⟩, ⟨366, "DU/1949/311"⟩, ⟨366, "DU/1970/245"⟩, ⟨366, "DU/2001/473"⟩, ⟨366, "DU/2001/1408"⟩, ⟨368, "DU/2000/489"⟩, ⟨369, "DU/1993/250"⟩, ⟨369, "DU/1994/96"⟩, ⟨369, "DU/1999/776"⟩, ⟨369, "DU/2000/489"⟩, ⟨369, "DU/2000/991"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1360
