import PlLaw.Ext

/-! DU/2016/1020: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1020
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2005/114" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2010/615" => .uchylony
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨29, "DU/2005/1538"⟩, ⟨113, "DU/1974/141"⟩, ⟨463, "DU/1983/173"⟩, ⟨464, "DU/1991/444"⟩, ⟨465, "DU/1991/493"⟩, ⟨466, "DU/1994/600"⟩, ⟨469, "DU/1994/627"⟩, ⟨470, "DU/1996/622"⟩, ⟨488, "DU/1997/555"⟩, ⟨489, "DU/1997/943"⟩, ⟨492, "DU/2002/1661"⟩, ⟨495, "DU/2005/114"⟩, ⟨513, "DU/2015/1777"⟩, ⟨527, "DU/2012/1529"⟩, ⟨527, "DU/2002/1204"⟩, ⟨528, "DU/2002/1204"⟩, ⟨535, "DU/2012/1529"⟩, ⟨537, "DU/2002/1204"⟩, ⟨581, "DU/1994/600"⟩, ⟨581, "DU/1997/555"⟩, ⟨581, "DU/2005/114"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/177"⟩, ⟨464, "DU/2004/177"⟩, ⟨465, "DU/2004/177"⟩, ⟨512, "DU/2010/615"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1020
