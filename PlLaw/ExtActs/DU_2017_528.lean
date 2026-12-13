import PlLaw.Ext

/-! DU/2017/528: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_528
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2016/2024" => .obowiazujacy
  | "DU/2016/2032" => .uchylony
  | "DU/2016/2048" => .obowiazujacy
  | "DU/2016/2137" => .uchylony
  | "DU/2016/2138" => .obowiazujacy
  | "DU/2017/379" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/88" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/2048"⟩, ⟨0, "DU/2017/60"⟩, ⟨0, "DU/1991/350"⟩, ⟨22, "DU/2016/2024"⟩, ⟨22, "DU/2016/2138"⟩, ⟨22, "DU/2017/88"⟩, ⟨22, "DU/2017/379"⟩, ⟨22, "DU/1999/930"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/2032"⟩, ⟨22, "DU/2016/2137"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_528
