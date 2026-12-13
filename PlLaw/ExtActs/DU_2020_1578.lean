import PlLaw.Ext

/-! DU/2020/1578: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1578
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2015/693" => .obowiazujacy
  | "DU/2020/1398" => .uchylony
  | "DU/2020/1492" => .obowiazujacy
  | "DU/2020/1493" => .obowiazujacy
  | "DU/2020/1575" => .uchylony
  | "DU/2020/252" => .obowiazujacy
  | "DU/2020/319" => .uchylony
  | "DU/2020/53" => .uchylony
  | "DU/2020/568" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/693"⟩, ⟨4, "DU/1964/296"⟩, ⟨5, "DU/2020/252"⟩, ⟨5, "DU/2020/568"⟩, ⟨5, "DU/2020/1222"⟩, ⟨5, "DU/1998/1118"⟩, ⟨6, "DU/2020/1492"⟩, ⟨6, "DU/2020/1493"⟩, ⟨6, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/319"⟩, ⟨4, "DU/2020/1575"⟩, ⟨5, "DU/2020/53"⟩, ⟨6, "DU/2020/1398"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1578
