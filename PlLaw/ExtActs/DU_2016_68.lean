import PlLaw.Ext

/-! DU/2016/68: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_68
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/1997/939"⟩, ⟨5, "DU/1997/939"⟩, ⟨6, "DU/1997/939"⟩, ⟨7, "DU/2012/855"⟩, ⟨8, "DU/2015/1844"⟩, ⟨9, "DU/2015/1844"⟩, ⟨10, "DU/2015/1844"⟩, ⟨11, "DU/2015/1844"⟩, ⟨12, "DU/2011/715"⟩, ⟨14, "DU/1994/591"⟩, ⟨15, "DU/1994/591"⟩, ⟨16, "DU/1994/591"⟩, ⟨17, "DU/1997/939"⟩, ⟨18, "DU/2000/1252"⟩, ⟨19, "DU/2012/855"⟩, ⟨20, "DU/1997/939"⟩, ⟨21, "DU/1997/938"⟩, ⟨23, "DU/2009/1240"⟩, ⟨25, "DU/2009/1240"⟩, ⟨26, "DU/2005/1538"⟩, ⟨27, "DU/2005/1538"⟩, ⟨28, "DU/2018/2215"⟩, ⟨30, "DU/2016/996"⟩, ⟨31, "DU/2016/996"⟩, ⟨43, "DU/1997/939"⟩, ⟨46, "DU/2006/1119"⟩, ⟨47, "DU/2012/855"⟩, ⟨49, "DU/1997/939"⟩, ⟨50, "DU/2012/855"⟩, ⟨51, "DU/2015/1844"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_68
