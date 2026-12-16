import PlLaw.Ext

/-! DU/1982/84: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1982_84
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/84" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2122" => .uchylony
  | "DU/2020/2072" => .uchylony
  | "DU/2021/1080" => .obowiazujacy
  | "DU/2021/1236" => .obowiazujacy
  | "DU/2021/1560" => .obowiazujacy
  | "DU/2022/504" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/1560"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1982/84"⟩, ⟨1, "DU/2021/1560"⟩, ⟨146, "DU/1998/1118"⟩, ⟨148, "DU/1974/141"⟩, ⟨183, "DU/2021/1080"⟩, ⟨183, "DU/2021/1236"⟩, ⟨183, "DU/2001/1070"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/2122"⟩, ⟨146, "DU/2022/504"⟩, ⟨183, "DU/2020/2072"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1982_84
