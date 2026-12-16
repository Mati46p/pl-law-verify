import PlLaw.Ext

/-! DU/2021/1927: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1927
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1992/428" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2017/730" => .obowiazujacy
  | "DU/2018/2500" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨67, "DU/1966/151"⟩, ⟨69, "DU/2015/1916"⟩, ⟨71, "DU/1982/230"⟩, ⟨72, "DU/1992/86"⟩, ⟨73, "DU/1992/428"⟩, ⟨78, "DU/2009/1240"⟩, ⟨81, "DU/2017/730"⟩, ⟨87, "DU/2018/2500"⟩, ⟨112, "DU/2009/1240"⟩, ⟨113, "DU/2009/1240"⟩, ⟨149, "DU/1966/151"⟩, ⟨149, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2003/1966"⟩, ⟨69, "DU/2003/1966"⟩, ⟨71, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1927
