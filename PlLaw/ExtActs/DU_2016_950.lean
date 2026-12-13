import PlLaw.Ext

/-! DU/2016/950: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_950
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1996/332" => .obowiazujacy
  | "DU/2003/1650" => .obowiazujacy
  | "DU/2007/330" => .obowiazujacy
  | "DU/2008/690" => .obowiazujacy
  | "DU/2011/1034" => .obowiazujacy
  | "DU/2011/166" => .obowiazujacy
  | "DU/2014/817" => .uchylony
  | "DU/2016/944" => .uchylony
  | "DU/2016/952" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨67, "DU/2011/166"⟩, ⟨85, "DU/2003/1650"⟩, ⟨85, "DU/2007/330"⟩, ⟨85, "DU/2008/690"⟩, ⟨85, "DU/2011/1034"⟩, ⟨123, "DU/1974/141"⟩, ⟨124, "DU/1974/141"⟩, ⟨126, "DU/1996/332"⟩, ⟨126, "DU/1997/375"⟩, ⟨126, "DU/1998/1057"⟩, ⟨126, "DU/2001/451"⟩, ⟨126, "DU/2010/1611"⟩, ⟨126, "DU/2015/457"⟩, ⟨126, "DU/1974/141"⟩, ⟨127, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨53, "DU/2014/817"⟩, ⟨53, "DU/2016/944"⟩, ⟨53, "DU/2016/952"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_950
