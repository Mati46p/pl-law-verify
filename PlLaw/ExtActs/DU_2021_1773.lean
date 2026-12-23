import PlLaw.Ext

/-! DU/2021/1773: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1773
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2020/1845" => .uchylony
  | "DU/2021/1236" => .obowiazujacy
  | "DU/2021/1285" => .uchylony
  | "DU/2021/1292" => .obowiazujacy
  | "DU/2021/1535" => .obowiazujacy
  | "DU/2021/1559" => .obowiazujacy
  | "DU/2021/305" => .uchylony
  | "DU/2021/711" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/1292"⟩, ⟨0, "DU/2021/1559"⟩, ⟨0, "DU/2004/2135"⟩, ⟨5, "DU/2008/1570"⟩, ⟨6, "DU/2021/1236"⟩, ⟨6, "DU/2021/1535"⟩, ⟨6, "DU/2009/1240"⟩, ⟨7, "DU/2011/654"⟩, ⟨13, "DU/2021/616"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1285"⟩, ⟨5, "DU/2020/1845"⟩, ⟨6, "DU/2021/305"⟩, ⟨7, "DU/2021/711"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1773
