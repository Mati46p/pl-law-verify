import PlLaw.Ext

/-! DU/2020/2157: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_2157
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2018/2232" => .uchylony
  | "DU/2018/305" => .obowiazujacy
  | "DU/2019/1541" => .uchylony
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/466" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1262" => .obowiazujacy
  | "DU/2020/1478" => .obowiazujacy
  | "DU/2020/1747" => .obowiazujacy
  | "DU/2020/1842" => .uchylony
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2020/2113" => .obowiazujacy
  | "DU/2020/2123" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/2112"⟩, ⟨0, "DU/2020/2113"⟩, ⟨0, "DU/2020/2123"⟩, ⟨0, "DU/2020/374"⟩, ⟨9, "DU/2019/2020"⟩, ⟨9, "DU/2020/374"⟩, ⟨15, "DU/2020/568"⟩, ⟨15, "DU/2015/1240"⟩, ⟨16, "DU/2018/305"⟩, ⟨17, "DU/2020/568"⟩, ⟨17, "DU/2020/695"⟩, ⟨17, "DU/2020/1086"⟩, ⟨17, "DU/2020/1262"⟩, ⟨17, "DU/2020/1478"⟩, ⟨17, "DU/2020/1747"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1842"⟩, ⟨9, "DU/2019/1541"⟩, ⟨9, "DU/1967/220"⟩, ⟨15, "DU/2018/2232"⟩, ⟨16, "DU/2019/466"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_2157
