import PlLaw.Ext

/-! DU/2001/1623: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1623
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/492" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1119" => .uchylony
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/1998/983" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/485" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1251" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1312" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/228" => .obowiazujacy
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2000/632" => .obowiazujacy
  | "DU/2000/679" => .uchylony
  | "DU/2000/69" => .obowiazujacy
  | "DU/2000/70" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1079" => .uchylony
  | "DU/2001/1082" => .uchylony
  | "DU/2001/1084" => .obowiazujacy
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/1116" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2000/1041"⟩, ⟨0, "DU/2001/459"⟩, ⟨0, "DU/2001/574"⟩, ⟨14, "DU/2000/958"⟩, ⟨14, "DU/2000/1268"⟩, ⟨14, "DU/2001/1189"⟩, ⟨14, "DU/1991/444"⟩, ⟨17, "DU/2001/1085"⟩, ⟨17, "DU/2001/1189"⟩, ⟨18, "DU/1998/872"⟩, ⟨18, "DU/1998/1126"⟩, ⟨18, "DU/2000/70"⟩, ⟨18, "DU/2000/136"⟩, ⟨18, "DU/2000/228"⟩, ⟨18, "DU/2000/239"⟩, ⟨18, "DU/2000/632"⟩, ⟨18, "DU/2000/1041"⟩, ⟨18, "DU/2000/1312"⟩, ⟨18, "DU/2001/497"⟩, ⟨18, "DU/2001/1084"⟩, ⟨18, "DU/2001/1194"⟩, ⟨19, "DU/1999/360"⟩, ⟨19, "DU/1999/778"⟩, ⟨19, "DU/1999/1255"⟩, ⟨19, "DU/2000/69"⟩, ⟨19, "DU/2000/136"⟩, ⟨19, "DU/2000/1041"⟩, ⟨19, "DU/2000/1315"⟩, ⟨19, "DU/2001/497"⟩, ⟨19, "DU/2001/961"⟩, ⟨19, "DU/2001/1070"⟩, ⟨19, "DU/2001/1116"⟩, ⟨19, "DU/2001/1368"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/983"⟩, ⟨0, "DU/1998/1119"⟩, ⟨14, "DU/2000/679"⟩, ⟨17, "DU/2001/1079"⟩, ⟨17, "DU/1991/492"⟩, ⟨19, "DU/1998/1014"⟩, ⟨19, "DU/1999/485"⟩, ⟨19, "DU/2000/550"⟩, ⟨19, "DU/2000/1251"⟩, ⟨19, "DU/2001/499"⟩, ⟨19, "DU/2001/1082"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1623
