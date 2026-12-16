import PlLaw.Ext

/-! DU/2015/1513: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1513
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2008/1317" => .uchylony
  | "DU/2010/226" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2025/146" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨19, "DU/2005/1538"⟩, ⟨21, "DU/2006/1119"⟩, ⟨42, "DU/2018/646"⟩, ⟨43, "DU/1997/939"⟩, ⟨58, "DU/2010/226"⟩, ⟨121, "DU/2016/996"⟩, ⟨127, "DU/2016/996"⟩, ⟨224, "DU/1960/168"⟩, ⟨235, "DU/1960/168"⟩, ⟨244, "DU/1960/168"⟩, ⟨258, "DU/2016/996"⟩, ⟨278, "DU/1960/168"⟩, ⟨284, "DU/1960/168"⟩, ⟨287, "DU/2016/996"⟩, ⟨293, "DU/1960/168"⟩, ⟨363, "DU/2000/1037"⟩, ⟨507, "DU/2025/146"⟩, ⟨513, "DU/2025/146"⟩, ⟨519, "DU/1997/939"⟩, ⟨520, "DU/2005/1538"⟩, ⟨521, "DU/2005/1537"⟩, ⟨522, "DU/1997/938"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨504, "DU/2008/1317"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1513
