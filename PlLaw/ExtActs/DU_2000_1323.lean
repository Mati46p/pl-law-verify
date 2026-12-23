import PlLaw.Ext

/-! DU/2000/1323: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1323
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1993/584" => .uchylony
  | "DU/1995/1" => .uchylony
  | "DU/1995/299" => .uchylony
  | "DU/1995/504" => .obowiazujacy
  | "DU/1996/268" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/128" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/255" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/357" => .uchylony
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/569" => .obowiazujacy
  | "DU/1997/692" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1112" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/431" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/684" => .uchylony
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/341" => .uchylony
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/484" => .obowiazujacy
  | "DU/1999/485" => .uchylony
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/867" => .uchylony
  | "DU/1999/931" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1118" => .obowiazujacy
  | "DU/2000/1251" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/291" => .obowiazujacy
  | "DU/2000/384" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/69" => .obowiazujacy
  | "DU/2000/70" => .obowiazujacy
  | "DU/2000/820" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/668"⟩, ⟨0, "DU/1998/1118"⟩, ⟨0, "DU/2000/136"⟩, ⟨0, "DU/2000/239"⟩, ⟨0, "DU/2000/291"⟩, ⟨0, "DU/1982/19"⟩, ⟨1, "DU/1995/504"⟩, ⟨1, "DU/1996/268"⟩, ⟨1, "DU/1996/496"⟩, ⟨1, "DU/1996/775"⟩, ⟨1, "DU/1997/349"⟩, ⟨1, "DU/1997/484"⟩, ⟨1, "DU/1998/668"⟩, ⟨1, "DU/1999/484"⟩, ⟨1, "DU/2000/70"⟩, ⟨1, "DU/2000/136"⟩, ⟨1, "DU/1991/464"⟩, ⟨5, "DU/1997/554"⟩, ⟨5, "DU/1997/770"⟩, ⟨5, "DU/1999/931"⟩, ⟨5, "DU/2000/1268"⟩, ⟨8, "DU/1997/255"⟩, ⟨8, "DU/1997/403"⟩, ⟨8, "DU/1997/569"⟩, ⟨8, "DU/1997/692"⟩, ⟨8, "DU/1997/770"⟩, ⟨8, "DU/1997/776"⟩, ⟨8, "DU/1998/431"⟩, ⟨8, "DU/1998/668"⟩, ⟨8, "DU/1998/887"⟩, ⟨8, "DU/1998/1118"⟩, ⟨8, "DU/1999/636"⟩, ⟨8, "DU/2000/136"⟩, ⟨8, "DU/2000/1118"⟩, ⟨10, "DU/1974/141"⟩, ⟨22, "DU/2000/136"⟩, ⟨22, "DU/2000/1041"⟩, ⟨30, "DU/1999/360"⟩, ⟨30, "DU/1999/778"⟩, ⟨30, "DU/1999/1255"⟩, ⟨30, "DU/2000/69"⟩, ⟨30, "DU/2000/136"⟩, ⟨30, "DU/2000/1041"⟩, ⟨30, "DU/2000/1315"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1997/357"⟩, ⟨1, "DU/1995/299"⟩, ⟨1, "DU/2000/550"⟩, ⟨5, "DU/1993/584"⟩, ⟨8, "DU/1997/128"⟩, ⟨8, "DU/1997/153"⟩, ⟨8, "DU/1998/684"⟩, ⟨8, "DU/1998/1112"⟩, ⟨8, "DU/2000/384"⟩, ⟨8, "DU/2000/550"⟩, ⟨8, "DU/2000/820"⟩, ⟨8, "DU/1995/1"⟩, ⟨30, "DU/1998/1014"⟩, ⟨30, "DU/1999/485"⟩, ⟨30, "DU/2000/550"⟩, ⟨30, "DU/2000/1251"⟩, ⟨32, "DU/1999/341"⟩, ⟨32, "DU/1999/867"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1323
