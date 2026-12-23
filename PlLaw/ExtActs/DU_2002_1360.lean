import PlLaw.Ext

/-! DU/2002/1360: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1360
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1993/250" => .uchylony
  | "DU/2000/489" => .uchylony
  | "DU/2001/636" => .obowiazujacy
  | "DU/2004/881" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2010/679" => .uchylony
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨124, "DU/2005/565"⟩, ⟨125, "DU/2001/636"⟩, ⟨196, "DU/2016/542"⟩, ⟨201, "DU/2018/646"⟩, ⟨224, "DU/2005/565"⟩, ⟨321, "DU/1960/168"⟩, ⟨325, "DU/2004/881"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨19, "DU/2010/679"⟩, ⟨356, "DU/2000/489"⟩, ⟨357, "DU/1993/250"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1360
