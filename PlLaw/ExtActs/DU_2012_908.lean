import PlLaw.Ext

/-! DU/2012/908: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_908
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1933/162" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/681" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/903" => .uchylony
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1002" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/622" => .obowiazujacy
  | "DU/2005/1221" => .uchylony
  | "DU/2005/2" => .uchylony
  | "DU/2006/674" => .uchylony
  | "DU/2007/424" => .uchylony
  | "DU/2007/437" => .uchylony
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2009/1380" => .uchylony
  | "DU/2010/1367" => .uchylony
  | "DU/2010/154" => .uchylony
  | "DU/2010/651" => .uchylony
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/114" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2011/1687" => .uchylony
  | "DU/2011/322" => .obowiazujacy
  | "DU/2012/264" => .uchylony
  | "DU/2012/592" => .uchylony
  | "DU/2012/642" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/943"⟩, ⟨14, "DU/1964/296"⟩, ⟨15, "DU/1974/141"⟩, ⟨16, "DU/1982/19"⟩, ⟨17, "DU/1990/179"⟩, ⟨18, "DU/2010/353"⟩, ⟨18, "DU/1991/351"⟩, ⟨21, "DU/1994/163"⟩, ⟨22, "DU/2011/114"⟩, ⟨22, "DU/2011/1092"⟩, ⟨22, "DU/1995/433"⟩, ⟨25, "DU/1996/491"⟩, ⟨29, "DU/1997/557"⟩, ⟨30, "DU/1997/539"⟩, ⟨31, "DU/1997/724"⟩, ⟨32, "DU/1997/741"⟩, ⟨33, "DU/1997/681"⟩, ⟨34, "DU/1997/740"⟩, ⟨43, "DU/1997/938"⟩, ⟨46, "DU/1998/1117"⟩, ⟨47, "DU/1998/1016"⟩, ⟨51, "DU/2001/18"⟩, ⟨54, "DU/2001/1198"⟩, ⟨55, "DU/2002/558"⟩, ⟨58, "DU/2002/676"⟩, ⟨59, "DU/2004/622"⟩, ⟨61, "DU/2007/590"⟩, ⟨68, "DU/2008/1227"⟩, ⟨72, "DU/2011/322"⟩, ⟨73, "DU/2011/1385"⟩, ⟨79, "DU/1974/141"⟩, ⟨80, "DU/2008/1505"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2007/437"⟩, ⟨9, "DU/1933/162"⟩, ⟨15, "DU/1998/94"⟩, ⟨16, "DU/2006/674"⟩, ⟨17, "DU/2011/1687"⟩, ⟨18, "DU/2009/1380"⟩, ⟨21, "DU/2012/592"⟩, ⟨22, "DU/2010/1367"⟩, ⟨30, "DU/2012/642"⟩, ⟨31, "DU/2003/1002"⟩, ⟨32, "DU/2010/651"⟩, ⟨34, "DU/2005/1221"⟩, ⟨43, "DU/2005/2"⟩, ⟨47, "DU/2007/424"⟩, ⟨50, "DU/1999/903"⟩, ⟨51, "DU/2012/264"⟩, ⟨58, "DU/2010/154"⟩, ⟨60, "DU/2004/1800"⟩, ⟨69, "DU/2009/1323"⟩, ⟨76, "DU/1933/162"⟩, ⟨79, "DU/1998/94"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_908
