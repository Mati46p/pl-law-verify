import PlLaw.Ext

/-! DU/2019/1680: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1680
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/591" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1571" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/1680" => .obowiazujacy
  | "DU/2019/351" => .uchylony
  | "DU/2020/1057" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2020/1423" => .obowiazujacy
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/293" => .uchylony
  | "DU/2020/471" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/729" => .uchylony
  | "DU/2020/782" => .obowiazujacy
  | "DU/2020/956" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2019/1680"⟩, ⟨0, "DU/2020/284"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2019/1680"⟩, ⟨3, "DU/2020/284"⟩, ⟨7, "DU/2003/873"⟩, ⟨11, "DU/2020/471"⟩, ⟨11, "DU/2020/782"⟩, ⟨11, "DU/2020/1086"⟩, ⟨11, "DU/2020/1378"⟩, ⟨11, "DU/2003/717"⟩, ⟨35, "DU/2019/1495"⟩, ⟨35, "DU/2019/1571"⟩, ⟨35, "DU/2019/1655"⟩, ⟨35, "DU/2019/1680"⟩, ⟨35, "DU/2020/568"⟩, ⟨35, "DU/1994/591"⟩, ⟨49, "DU/2020/956"⟩, ⟨49, "DU/2020/1423"⟩, ⟨49, "DU/2001/1148"⟩, ⟨62, "DU/2003/717"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/2020/1057"⟩, ⟨11, "DU/2020/293"⟩, ⟨35, "DU/2019/351"⟩, ⟨49, "DU/2020/729"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1680
