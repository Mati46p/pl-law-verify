import PlLaw.Ext

/-! DU/2016/929: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_929
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1993/34" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2016/929" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2399" => .uchylony
  | "DU/2020/805" => .uchylony
  | "DU/2021/291" => .uchylony
  | "DU/2021/353" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2016/929"⟩, ⟨0, "DU/2020/1738"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2016/929"⟩, ⟨3, "DU/2020/1738"⟩, ⟨47, "DU/1997/679"⟩, ⟨59, "DU/1993/34"⟩, ⟨63, "DU/2021/353"⟩, ⟨63, "DU/1998/1118"⟩, ⟨79, "DU/1993/34"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨47, "DU/2019/2399"⟩, ⟨59, "DU/2020/805"⟩, ⟨63, "DU/2021/291"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_929
