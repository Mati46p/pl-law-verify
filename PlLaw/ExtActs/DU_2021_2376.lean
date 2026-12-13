import PlLaw.Ext

/-! DU/2021/2376: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2376
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2021/1093" => .obowiazujacy
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1505" => .obowiazujacy
  | "DU/2021/1642" => .obowiazujacy
  | "DU/2021/1873" => .obowiazujacy
  | "DU/2021/2269" => .obowiazujacy
  | "DU/2021/610" => .uchylony
  | "DU/2021/716" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/1093"⟩, ⟨0, "DU/2021/1873"⟩, ⟨0, "DU/2015/478"⟩, ⟨47, "DU/1991/350"⟩, ⟨48, "DU/1997/348"⟩, ⟨64, "DU/2021/1093"⟩, ⟨64, "DU/2021/1505"⟩, ⟨64, "DU/2021/1642"⟩, ⟨64, "DU/2021/2269"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/610"⟩, ⟨47, "DU/2021/1128"⟩, ⟨48, "DU/2021/716"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2376
