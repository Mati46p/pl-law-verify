import PlLaw.Ext

/-! DU/2019/643: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_643
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1993/34" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2018/1044" => .uchylony
  | "DU/2018/1293" => .obowiazujacy
  | "DU/2018/1592" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1716" => .obowiazujacy
  | "DU/2018/1954" => .uchylony
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2354" => .obowiazujacy
  | "DU/2019/361" => .uchylony
  | "DU/2019/622" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/2245"⟩, ⟨0, "DU/2018/2354"⟩, ⟨96, "DU/1993/34"⟩, ⟨100, "DU/2018/1293"⟩, ⟨100, "DU/2018/1592"⟩, ⟨100, "DU/2018/1669"⟩, ⟨100, "DU/2018/1716"⟩, ⟨100, "DU/2006/1635"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1954"⟩, ⟨0, "DU/2004/1800"⟩, ⟨96, "DU/2019/361"⟩, ⟨100, "DU/2018/1044"⟩, ⟨100, "DU/2019/622"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_643
