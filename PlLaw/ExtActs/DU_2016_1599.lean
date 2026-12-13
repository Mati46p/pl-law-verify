import PlLaw.Ext

/-! DU/2016/1599: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1599
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2014/1446" => .uchylony
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2015/1505" => .obowiazujacy
  | "DU/2015/2100" => .uchylony
  | "DU/2015/397" => .obowiazujacy
  | "DU/2015/774" => .obowiazujacy
  | "DU/2016/1020" => .obowiazujacy
  | "DU/2016/1165" => .obowiazujacy
  | "DU/2016/1250" => .obowiazujacy
  | "DU/2016/1330" => .obowiazujacy
  | "DU/2016/290" => .uchylony
  | "DU/2016/422" => .obowiazujacy
  | "DU/2016/903" => .obowiazujacy
  | "DU/2016/961" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨23, "DU/2015/1322"⟩, ⟨49, "DU/2015/397"⟩, ⟨49, "DU/2015/774"⟩, ⟨49, "DU/2015/1505"⟩, ⟨49, "DU/2016/1330"⟩, ⟨49, "DU/2003/1568"⟩, ⟨55, "DU/2016/961"⟩, ⟨55, "DU/2016/1165"⟩, ⟨55, "DU/2016/1250"⟩, ⟨55, "DU/1994/414"⟩, ⟨68, "DU/2016/422"⟩, ⟨68, "DU/2016/586"⟩, ⟨68, "DU/2016/903"⟩, ⟨68, "DU/2016/1020"⟩, ⟨68, "DU/1991/444"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨49, "DU/2014/1446"⟩, ⟨55, "DU/2016/290"⟩, ⟨68, "DU/2015/2100"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1599
