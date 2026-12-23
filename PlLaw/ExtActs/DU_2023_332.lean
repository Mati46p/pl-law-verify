import PlLaw.Ext

/-! DU/2023/332: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_332
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/80" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1130" => .obowiazujacy
  | "DU/2022/1223" => .uchylony
  | "DU/2022/1634" => .uchylony
  | "DU/2022/2068" => .obowiazujacy
  | "DU/2022/2157" => .uchylony
  | "DU/2022/2727" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨41, "DU/2009/1240"⟩, ⟨57, "DU/1982/80"⟩, ⟨59, "DU/2009/1240"⟩, ⟨60, "DU/2009/1240"⟩, ⟨61, "DU/2009/1240"⟩, ⟨82, "DU/2009/1240"⟩, ⟨109, "DU/2022/2727"⟩, ⟨109, "DU/2008/634"⟩, ⟨113, "DU/2009/1240"⟩, ⟨131, "DU/2022/2068"⟩, ⟨131, "DU/2015/1130"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨41, "DU/2022/1634"⟩, ⟨57, "DU/2022/1223"⟩, ⟨109, "DU/2022/2157"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_332
