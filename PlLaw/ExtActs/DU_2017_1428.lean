import PlLaw.Ext

/-! DU/2017/1428: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1428
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2014/567" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2017/777" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/31"⟩, ⟨1, "DU/1991/350"⟩, ⟨4, "DU/1997/776"⟩, ⟨9, "DU/1997/926"⟩, ⟨12, "DU/1998/887"⟩, ⟨13, "DU/2003/2255"⟩, ⟨66, "DU/2004/593"⟩, ⟨72, "DU/2004/2135"⟩, ⟨80, "DU/2007/1378"⟩, ⟨114, "DU/2011/235"⟩, ⟨206, "DU/2014/567"⟩, ⟨214, "DU/2014/1863"⟩, ⟨254, "DU/2016/195"⟩, ⟨302, "DU/2017/777"⟩, ⟨328, "DU/2008/1505"⟩, ⟨338, "DU/1974/141"⟩, ⟨340, "DU/2008/1505"⟩, ⟨350, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨69, "DU/2004/1001"⟩, ⟨77, "DU/2005/1365"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1428
