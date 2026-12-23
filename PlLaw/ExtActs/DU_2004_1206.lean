import PlLaw.Ext

/-! DU/2004/1206: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_1206
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/576" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2005/2104" => .uchylony
  | "DU/2005/2251" => .obowiazujacy
  | "DU/2005/759" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/2018/1668"⟩, ⟨152, "DU/2019/2019"⟩, ⟨215, "DU/2005/2251"⟩, ⟨215, "DU/1994/627"⟩, ⟨215, "DU/2003/789"⟩, ⟨215, "DU/2017/1566"⟩, ⟨223, "DU/1964/93"⟩, ⟨249, "DU/1998/576"⟩, ⟨296, "DU/2005/759"⟩, ⟨298, "DU/2015/1240"⟩, ⟨337, "DU/2015/1240"⟩, ⟨535, "DU/2000/1158"⟩, ⟨540, "DU/2001/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨45, "DU/2005/2104"⟩, ⟨151, "DU/2005/2104"⟩, ⟨216, "DU/1998/1014"⟩, ⟨248, "DU/1998/1014"⟩, ⟨546, "DU/2000/550"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_1206
