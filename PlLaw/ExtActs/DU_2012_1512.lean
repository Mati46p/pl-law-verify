import PlLaw.Ext

/-! DU/2012/1512: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_1512
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1995/724" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/2003/1299" => .uchylony
  | "DU/2003/1300" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨98, "DU/1960/168"⟩, ⟨150, "DU/2003/1300"⟩, ⟨298, "DU/1960/168"⟩, ⟨384, "DU/2005/565"⟩, ⟨458, "DU/2005/565"⟩, ⟨681, "DU/1960/168"⟩, ⟨708, "DU/1960/168"⟩, ⟨730, "DU/2004/880"⟩, ⟨786, "DU/2003/1300"⟩, ⟨828, "DU/2005/565"⟩, ⟨869, "DU/1960/168"⟩, ⟨1096, "DU/1960/168"⟩, ⟨1189, "DU/2003/1300"⟩, ⟨1413, "DU/2018/646"⟩, ⟨1424, "DU/1997/926"⟩, ⟨1473, "DU/2008/1570"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1489, "DU/2004/94"⟩, ⟨1494, "DU/1995/724"⟩, ⟨1495, "DU/1995/724"⟩, ⟨1496, "DU/1995/724"⟩, ⟨1500, "DU/2003/1299"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1512
