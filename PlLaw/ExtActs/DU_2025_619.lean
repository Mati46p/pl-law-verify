import PlLaw.Ext

/-! DU/2025/619: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_619
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/27" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/2001/42" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2011/1038" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/1650"⟩, ⟨11, "DU/1964/93"⟩, ⟨71, "DU/1991/27"⟩, ⟨72, "DU/1991/179"⟩, ⟨75, "DU/1997/152"⟩, ⟨78, "DU/2001/42"⟩, ⟨79, "DU/2003/1176"⟩, ⟨80, "DU/2003/1268"⟩, ⟨81, "DU/2003/2255"⟩, ⟨82, "DU/2006/1043"⟩, ⟨89, "DU/2006/1635"⟩, ⟨89, "DU/2013/1650"⟩, ⟨90, "DU/2011/1038"⟩, ⟨91, "DU/2011/1039"⟩, ⟨94, "DU/2016/65"⟩, ⟨97, "DU/2016/195"⟩, ⟨100, "DU/2017/59"⟩, ⟨101, "DU/2018/649"⟩, ⟨104, "DU/2018/1668"⟩, ⟨105, "DU/2023/1429"⟩, ⟨108, "DU/2024/858"⟩, ⟨120, "DU/1991/27"⟩, ⟨120, "DU/2001/42"⟩, ⟨120, "DU/2003/1268"⟩, ⟨120, "DU/2006/1635"⟩, ⟨120, "DU/2016/195"⟩, ⟨120, "DU/2018/1668"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_619
