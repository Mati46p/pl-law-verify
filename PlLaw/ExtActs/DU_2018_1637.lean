import PlLaw.Ext

/-! DU/2018/1637: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1637
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1926" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/67" => .uchylony
  | "DU/2018/319" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1993/211"⟩, ⟨5, "DU/1964/296"⟩, ⟨8, "DU/1997/348"⟩, ⟨9, "DU/2001/1381"⟩, ⟨9, "DU/1993/211"⟩, ⟨10, "DU/2002/1112"⟩, ⟨10, "DU/1993/211"⟩, ⟨11, "DU/2003/592"⟩, ⟨11, "DU/1993/211"⟩, ⟨12, "DU/2007/331"⟩, ⟨13, "DU/2011/322"⟩, ⟨13, "DU/1993/211"⟩, ⟨14, "DU/2011/981"⟩, ⟨15, "DU/2015/1348"⟩, ⟨15, "DU/1993/211"⟩, ⟨16, "DU/2015/1926"⟩, ⟨17, "DU/1993/211"⟩, ⟨18, "DU/1993/211"⟩, ⟨19, "DU/2016/996"⟩, ⟨19, "DU/1993/211"⟩, ⟨21, "DU/1993/211"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨20, "DU/2017/67"⟩, ⟨21, "DU/2018/319"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1637
