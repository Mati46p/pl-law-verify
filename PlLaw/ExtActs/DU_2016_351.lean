import PlLaw.Ext

/-! DU/2016/351: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_351
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/282" => .uchylony
  | "DU/2001/1403" => .uchylony
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2003/760" => .uchylony
  | "DU/2011/696" => .obowiazujacy
  | "DU/2013/1211" => .uchylony
  | "DU/2014/1414" => .uchylony
  | "DU/2014/1502" => .uchylony
  | "DU/2014/1822" => .obowiazujacy
  | "DU/2014/213" => .uchylony
  | "DU/2014/773" => .obowiazujacy
  | "DU/2015/1830" => .obowiazujacy
  | "DU/2015/1991" => .obowiazujacy
  | "DU/2015/2008" => .uchylony
  | "DU/2015/345" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨69, "DU/1974/141"⟩, ⟨72, "DU/2014/773"⟩, ⟨72, "DU/2015/1830"⟩, ⟨87, "DU/2002/1679"⟩, ⟨116, "DU/2015/1830"⟩, ⟨116, "DU/2015/1991"⟩, ⟨116, "DU/2011/696"⟩, ⟨123, "DU/2014/1822"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨13, "DU/2014/1414"⟩, ⟨13, "DU/2003/1750"⟩, ⟨61, "DU/2001/1403"⟩, ⟨69, "DU/2014/1502"⟩, ⟨72, "DU/2013/1211"⟩, ⟨72, "DU/1974/282"⟩, ⟨87, "DU/2015/2008"⟩, ⟨116, "DU/2015/345"⟩, ⟨123, "DU/2014/213"⟩, ⟨123, "DU/2003/760"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_351
