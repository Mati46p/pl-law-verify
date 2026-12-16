import PlLaw.Ext

/-! DU/2016/65: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_65
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/27" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2001/42" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2008/394" => .uchylony
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2025/619" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/2006/1043"⟩, ⟨14, "DU/2013/1650"⟩, ⟨16, "DU/2013/1650"⟩, ⟨18, "DU/2013/1650"⟩, ⟨21, "DU/2013/1650"⟩, ⟨52, "DU/1997/943"⟩, ⟨69, "DU/2002/1679"⟩, ⟨74, "DU/1960/168"⟩, ⟨88, "DU/2018/647"⟩, ⟨95, "DU/2002/1679"⟩, ⟨231, "DU/2002/1679"⟩, ⟨306, "DU/2018/649"⟩, ⟨356, "DU/2002/1679"⟩, ⟨378, "DU/2002/1679"⟩, ⟨451, "DU/2018/649"⟩, ⟨511, "DU/2018/647"⟩, ⟨560, "DU/2025/619"⟩, ⟨560, "DU/1991/27"⟩, ⟨561, "DU/1991/179"⟩, ⟨562, "DU/1997/152"⟩, ⟨563, "DU/2001/42"⟩, ⟨564, "DU/2011/1039"⟩, ⟨565, "DU/1997/943"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨556, "DU/2008/394"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_65
