import PlLaw.Ext

/-! DU/2015/2281: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_2281
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1991/75" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2002/1301" => .obowiazujacy
  | "DU/2002/1956" => .obowiazujacy
  | "DU/2002/985" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2006/1027" => .uchylony
  | "DU/2007/556" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/903" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2014/1533" => .obowiazujacy
  | "DU/2014/1741" => .obowiazujacy
  | "DU/2014/575" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2015/1273" => .obowiazujacy
  | "DU/2015/1864" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/943"⟩, ⟨6, "DU/1985/60"⟩, ⟨7, "DU/1989/163"⟩, ⟨8, "DU/1990/179"⟩, ⟨11, "DU/1990/462"⟩, ⟨12, "DU/1991/75"⟩, ⟨14, "DU/1995/439"⟩, ⟨15, "DU/1995/702"⟩, ⟨16, "DU/1997/555"⟩, ⟨19, "DU/1997/602"⟩, ⟨41, "DU/1998/887"⟩, ⟨46, "DU/2002/985"⟩, ⟨47, "DU/2002/1301"⟩, ⟨48, "DU/2002/1956"⟩, ⟨49, "DU/2003/1152"⟩, ⟨71, "DU/2007/556"⟩, ⟨72, "DU/2009/1708"⟩, ⟨76, "DU/2010/616"⟩, ⟨77, "DU/2010/675"⟩, ⟨78, "DU/2010/1228"⟩, ⟨79, "DU/2010/1131"⟩, ⟨89, "DU/2010/1427"⟩, ⟨101, "DU/2011/112"⟩, ⟨102, "DU/2011/151"⟩, ⟨116, "DU/2011/657"⟩, ⟨117, "DU/2011/903"⟩, ⟨118, "DU/2013/21"⟩, ⟨119, "DU/2014/575"⟩, ⟨120, "DU/2014/1533"⟩, ⟨121, "DU/2014/1741"⟩, ⟨133, "DU/2015/1272"⟩, ⟨134, "DU/2015/1273"⟩, ⟨146, "DU/2015/1864"⟩, ⟨164, "DU/1974/141"⟩, ⟨165, "DU/2008/1505"⟩, ⟨166, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/1967/220"⟩, ⟨13, "DU/1991/442"⟩, ⟨38, "DU/1997/883"⟩, ⟨50, "DU/2004/1800"⟩, ⟨66, "DU/2006/1027"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_2281
