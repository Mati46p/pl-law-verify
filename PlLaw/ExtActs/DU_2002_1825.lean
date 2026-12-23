import PlLaw.Ext

/-! DU/2002/1825: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1825
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/1999/1216" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/483" => .obowiazujacy
  | "DU/2000/649" => .obowiazujacy
  | "DU/2001/1149" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1452" => .obowiazujacy
  | "DU/2001/1798" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/763" => .obowiazujacy
  | "DU/2002/1671" => .uchylony
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/602"⟩, ⟨0, "DU/1997/779"⟩, ⟨0, "DU/1997/1086"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/1998/872"⟩, ⟨0, "DU/1999/1216"⟩, ⟨0, "DU/2000/136"⟩, ⟨0, "DU/2000/483"⟩, ⟨0, "DU/2000/649"⟩, ⟨0, "DU/2001/1149"⟩, ⟨0, "DU/2001/1189"⟩, ⟨0, "DU/2001/1194"⟩, ⟨0, "DU/2001/1353"⟩, ⟨0, "DU/2001/1371"⟩, ⟨0, "DU/2001/1444"⟩, ⟨0, "DU/2001/1452"⟩, ⟨0, "DU/2002/253"⟩, ⟨0, "DU/2002/676"⟩, ⟨0, "DU/2002/804"⟩, ⟨0, "DU/2002/1524"⟩, ⟨23, "DU/2001/1444"⟩, ⟨23, "DU/2001/1798"⟩, ⟨23, "DU/2001/763"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/298"⟩, ⟨0, "DU/2002/984"⟩, ⟨0, "DU/2002/1671"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1825
