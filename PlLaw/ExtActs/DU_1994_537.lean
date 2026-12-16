import PlLaw.Ext

/-! DU/1994/537: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_537
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/537" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/111" => .uchylony
  | "DU/2020/1876" => .uchylony
  | "DU/2020/2369" => .obowiazujacy
  | "DU/2020/619" => .uchylony
  | "DU/2021/1162" => .obowiazujacy
  | "DU/2021/1621" => .obowiazujacy
  | "DU/2021/291" => .uchylony
  | "DU/2021/353" => .obowiazujacy
  | "DU/2021/794" => .obowiazujacy
  | "DU/2021/803" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/794"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1994/537"⟩, ⟨1, "DU/2021/794"⟩, ⟨59, "DU/2021/353"⟩, ⟨59, "DU/2021/794"⟩, ⟨59, "DU/2021/1621"⟩, ⟨59, "DU/1998/1118"⟩, ⟨79, "DU/2020/2369"⟩, ⟨79, "DU/2021/794"⟩, ⟨79, "DU/2021/803"⟩, ⟨79, "DU/2004/593"⟩, ⟨80, "DU/2004/593"⟩, ⟨81, "DU/2021/1162"⟩, ⟨81, "DU/2004/593"⟩, ⟨81, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/619"⟩, ⟨59, "DU/2021/291"⟩, ⟨79, "DU/2020/1876"⟩, ⟨81, "DU/2020/111"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_537
