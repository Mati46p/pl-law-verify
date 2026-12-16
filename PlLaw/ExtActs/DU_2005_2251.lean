import PlLaw.Ext

/-! DU/2005/2251: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_2251
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1997/780" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2005/2251" => .obowiazujacy
  | "DU/2018/203" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1043" => .uchylony
  | "DU/2020/1087" => .obowiazujacy
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2020/1747" => .obowiazujacy
  | "DU/2020/2338" => .obowiazujacy
  | "DU/2020/470" => .uchylony
  | "DU/2020/471" => .obowiazujacy
  | "DU/2021/54" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2020/1747"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2005/2251"⟩, ⟨1, "DU/2020/1747"⟩, ⟨5, "DU/2020/471"⟩, ⟨5, "DU/2020/1087"⟩, ⟨5, "DU/2020/2338"⟩, ⟨5, "DU/2021/54"⟩, ⟨5, "DU/2020/1378"⟩, ⟨5, "DU/2020/1778"⟩, ⟨5, "DU/1985/60"⟩, ⟨5, "DU/2003/789"⟩, ⟨15, "DU/1985/60"⟩, ⟨18, "DU/2003/789"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/203"⟩, ⟨5, "DU/2020/470"⟩, ⟨5, "DU/2020/1043"⟩, ⟨33, "DU/1997/780"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_2251
