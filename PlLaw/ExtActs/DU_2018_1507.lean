import PlLaw.Ext

/-! DU/2018/1507: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1507
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/444" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/2004/2507" => .obowiazujacy
  | "DU/2017/1295" => .uchylony
  | "DU/2017/788" => .uchylony
  | "DU/2018/1479" => .obowiazujacy
  | "DU/2018/50" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/651" => .obowiazujacy
  | "DU/2018/711" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/50"⟩, ⟨0, "DU/2018/650"⟩, ⟨0, "DU/2018/651"⟩, ⟨0, "DU/1995/713"⟩, ⟨14, "DU/2018/650"⟩, ⟨14, "DU/2018/651"⟩, ⟨14, "DU/2018/1479"⟩, ⟨14, "DU/1991/444"⟩, ⟨20, "DU/2004/2507"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1295"⟩, ⟨14, "DU/2017/788"⟩, ⟨20, "DU/2018/711"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1507
