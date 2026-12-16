import PlLaw.Ext

/-! DU/2017/1473: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1473
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/152" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2017/1473" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/1801" => .uchylony
  | "DU/2021/195" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1352" => .obowiazujacy
  | "DU/2022/1614" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1731" => .uchylony
  | "DU/2022/1733" => .obowiazujacy
  | "DU/2022/633" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/1352"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2017/1473"⟩, ⟨1, "DU/2022/1352"⟩, ⟨5, "DU/2022/655"⟩, ⟨5, "DU/2022/974"⟩, ⟨5, "DU/2022/1079"⟩, ⟨5, "DU/2011/654"⟩, ⟨7, "DU/2011/654"⟩, ⟨9, "DU/2011/654"⟩, ⟨10, "DU/2022/1733"⟩, ⟨10, "DU/1997/152"⟩, ⟨11, "DU/1997/152"⟩, ⟨18, "DU/2011/654"⟩, ⟨21, "DU/1997/152"⟩, ⟨32, "DU/2011/654"⟩, ⟨34, "DU/1997/152"⟩, ⟨38, "DU/2011/654"⟩, ⟨39, "DU/2007/589"⟩, ⟨45, "DU/2022/655"⟩, ⟨45, "DU/2022/1700"⟩, ⟨45, "DU/2011/654"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1801"⟩, ⟨5, "DU/2022/633"⟩, ⟨10, "DU/2022/1731"⟩, ⟨39, "DU/2022/1614"⟩, ⟨45, "DU/2021/195"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1473
