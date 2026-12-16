import PlLaw.Ext

/-! DU/2026/451: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_451
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/591" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1998/576"⟩, ⟨6, "DU/1998/576"⟩, ⟨7, "DU/1998/576"⟩, ⟨8, "DU/2006/1658"⟩, ⟨12, "DU/2017/59"⟩, ⟨13, "DU/2003/873"⟩, ⟨18, "DU/2017/59"⟩, ⟨19, "DU/2017/59"⟩, ⟨31, "DU/2015/1240"⟩, ⟨32, "DU/2015/1240"⟩, ⟨34, "DU/2025/620"⟩, ⟨45, "DU/2017/59"⟩, ⟨46, "DU/2017/59"⟩, ⟨47, "DU/2003/873"⟩, ⟨48, "DU/2000/1158"⟩, ⟨101, "DU/1998/576"⟩, ⟨114, "DU/2009/1240"⟩, ⟨115, "DU/2009/1240"⟩, ⟨118, "DU/1994/591"⟩, ⟨120, "DU/1998/576"⟩, ⟨125, "DU/2017/59"⟩, ⟨138, "DU/2020/1378"⟩, ⟨139, "DU/2025/620"⟩, ⟨148, "DU/2015/1240"⟩, ⟨149, "DU/2015/1240"⟩, ⟨151, "DU/2025/620"⟩, ⟨162, "DU/2017/59"⟩, ⟨163, "DU/2017/59"⟩, ⟨164, "DU/2003/873"⟩, ⟨165, "DU/2000/1158"⟩, ⟨191, "DU/2009/1240"⟩, ⟨192, "DU/2009/1240"⟩, ⟨193, "DU/1994/591"⟩, ⟨221, "DU/1998/576"⟩, ⟨221, "DU/2025/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_451
