import PlLaw.Ext

/-! DU/2018/1590: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1590
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2014/906" => .obowiazujacy
  | "DU/2017/1405" => .uchylony
  | "DU/2017/2302" => .uchylony
  | "DU/2018/10" => .obowiazujacy
  | "DU/2018/1356" => .obowiazujacy
  | "DU/2018/142" => .uchylony
  | "DU/2018/1479" => .obowiazujacy
  | "DU/2018/1564" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/799" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/700"⟩, ⟨78, "DU/2018/1356"⟩, ⟨78, "DU/2018/1479"⟩, ⟨78, "DU/2018/1564"⟩, ⟨78, "DU/2001/627"⟩, ⟨81, "DU/2008/1227"⟩, ⟨93, "DU/2014/906"⟩, ⟨128, "DU/2018/10"⟩, ⟨128, "DU/2018/650"⟩, ⟨128, "DU/2004/880"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/2302"⟩, ⟨78, "DU/2018/799"⟩, ⟨81, "DU/2017/1405"⟩, ⟨128, "DU/2018/142"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1590
