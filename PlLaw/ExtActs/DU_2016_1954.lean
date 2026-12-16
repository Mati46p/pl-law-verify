import PlLaw.Ext

/-! DU/2016/1954: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1954
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1984/272" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1995/243" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/628" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2002/1301" => .obowiazujacy
  | "DU/2002/1672" => .uchylony
  | "DU/2002/558" => .obowiazujacy
  | "DU/2002/985" => .obowiazujacy
  | "DU/2003/1936" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/94" => .uchylony
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2010/1496" => .uchylony
  | "DU/2010/616" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2013/1014" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/943"⟩, ⟨4, "DU/1984/272"⟩, ⟨21, "DU/1990/461"⟩, ⟨22, "DU/1991/425"⟩, ⟨36, "DU/1995/243"⟩, ⟨40, "DU/1997/44"⟩, ⟨45, "DU/1997/628"⟩, ⟨46, "DU/1999/549"⟩, ⟨47, "DU/2001/43"⟩, ⟨48, "DU/2002/558"⟩, ⟨49, "DU/2002/985"⟩, ⟨50, "DU/2002/1301"⟩, ⟨56, "DU/2003/1936"⟩, ⟨61, "DU/2006/1658"⟩, ⟨62, "DU/2007/590"⟩, ⟨63, "DU/2010/616"⟩, ⟨71, "DU/2011/13"⟩, ⟨77, "DU/2011/1367"⟩, ⟨99, "DU/2013/21"⟩, ⟨103, "DU/2013/1014"⟩, ⟨104, "DU/2015/1272"⟩, ⟨131, "DU/1974/141"⟩, ⟨132, "DU/2008/1505"⟩, ⟨133, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨37, "DU/1996/493"⟩, ⟨53, "DU/2002/1672"⟩, ⟨57, "DU/2004/94"⟩, ⟨58, "DU/2004/1800"⟩, ⟨66, "DU/2010/1496"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1954
