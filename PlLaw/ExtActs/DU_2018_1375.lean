import PlLaw.Ext

/-! DU/2018/1375: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1375
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/681" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2011/451" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2015/28" => .obowiazujacy
  | "DU/2016/1718" => .uchylony
  | "DU/2017/1371" => .uchylony
  | "DU/2017/2211" => .uchylony
  | "DU/2018/1039" => .obowiazujacy
  | "DU/2018/1128" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/160" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/697" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/650"⟩, ⟨0, "DU/2018/697"⟩, ⟨0, "DU/2018/1039"⟩, ⟨0, "DU/2001/1381"⟩, ⟨65, "DU/1997/681"⟩, ⟨66, "DU/2011/451"⟩, ⟨72, "DU/2018/138"⟩, ⟨72, "DU/2018/650"⟩, ⟨72, "DU/2018/1128"⟩, ⟨72, "DU/2011/654"⟩, ⟨76, "DU/2015/28"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/2211"⟩, ⟨65, "DU/2017/1371"⟩, ⟨66, "DU/2016/1718"⟩, ⟨72, "DU/2018/160"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1375
