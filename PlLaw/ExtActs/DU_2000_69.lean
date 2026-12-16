import PlLaw.Ext

/-! DU/2000/69: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_69
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/2000/69" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/141" => .uchylony
  | "DU/2022/1124" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/2151" => .uchylony
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2022/2311" => .obowiazujacy
  | "DU/2022/2581" => .obowiazujacy
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/447" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/2140"⟩, ⟨0, "DU/2022/2243"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2000/69"⟩, ⟨1, "DU/2022/2140"⟩, ⟨1, "DU/2022/2243"⟩, ⟨42, "DU/2022/2311"⟩, ⟨42, "DU/2022/2581"⟩, ⟨42, "DU/2022/2600"⟩, ⟨42, "DU/1971/114"⟩, ⟨42, "DU/2001/1148"⟩, ⟨113, "DU/2022/1700"⟩, ⟨113, "DU/2022/2140"⟩, ⟨113, "DU/2011/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/141"⟩, ⟨42, "DU/2022/2151"⟩, ⟨42, "DU/2022/1124"⟩, ⟨113, "DU/2022/447"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_69
