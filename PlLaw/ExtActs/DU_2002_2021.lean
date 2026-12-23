import PlLaw.Ext

/-! DU/2002/2021: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_2021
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
  | "DU/2001/298" => .uchylony
  | "DU/2002/110" => .obowiazujacy
  | "DU/2002/1671" => .uchylony
  | "DU/2002/1825" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2002/110"⟩, ⟨3, "DU/1997/602"⟩, ⟨3, "DU/1997/779"⟩, ⟨3, "DU/1997/1086"⟩, ⟨3, "DU/1998/668"⟩, ⟨3, "DU/1998/872"⟩, ⟨3, "DU/1999/1216"⟩, ⟨3, "DU/2000/136"⟩, ⟨3, "DU/2000/483"⟩, ⟨3, "DU/2000/649"⟩, ⟨3, "DU/2001/1149"⟩, ⟨3, "DU/2001/1189"⟩, ⟨3, "DU/2001/1194"⟩, ⟨3, "DU/2001/1353"⟩, ⟨3, "DU/2001/1371"⟩, ⟨3, "DU/2001/1444"⟩, ⟨3, "DU/2001/1452"⟩, ⟨3, "DU/2002/253"⟩, ⟨3, "DU/2002/676"⟩, ⟨3, "DU/2002/804"⟩, ⟨3, "DU/2002/1524"⟩, ⟨3, "DU/2002/1825"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2001/298"⟩, ⟨3, "DU/2002/984"⟩, ⟨3, "DU/2002/1671"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_2021
