import PlLaw.Ext

/-! DU/2009/1706: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1706
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1985/138" => .uchylony
  | "DU/1996/410" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1269" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2003/1750" => .uchylony
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2004/2416" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1417" => .uchylony
  | "DU/2005/2259" => .obowiazujacy
  | "DU/2006/674" => .uchylony
  | "DU/2006/992" => .uchylony
  | "DU/2007/1655" => .uchylony
  | "DU/2008/1487" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/39" => .uchylony
  | "DU/2008/415" => .uchylony
  | "DU/2008/857" => .uchylony
  | "DU/2008/892" => .uchylony
  | "DU/2008/92" => .uchylony
  | "DU/2009/1217" => .uchylony
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/1362" => .uchylony
  | "DU/2009/1375" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1981/101"⟩, ⟨4, "DU/1982/19"⟩, ⟨9, "DU/1997/152"⟩, ⟨14, "DU/1997/776"⟩, ⟨18, "DU/1999/1255"⟩, ⟨28, "DU/2001/1070"⟩, ⟨29, "DU/2002/1269"⟩, ⟨36, "DU/2003/2255"⟩, ⟨50, "DU/2009/1551"⟩, ⟨50, "DU/2004/593"⟩, ⟨54, "DU/2005/2259"⟩, ⟨54, "DU/2008/1487"⟩, ⟨60, "DU/2008/1505"⟩, ⟨60, "DU/2009/1241"⟩, ⟨63, "DU/2009/1241"⟩, ⟨66, "DU/2009/1375"⟩, ⟨77, "DU/1997/152"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/2416"⟩, ⟨0, "DU/1967/220"⟩, ⟨4, "DU/2006/674"⟩, ⟨5, "DU/2008/39"⟩, ⟨5, "DU/1985/138"⟩, ⟨6, "DU/2009/1217"⟩, ⟨6, "DU/1996/410"⟩, ⟨9, "DU/2008/857"⟩, ⟨14, "DU/2008/92"⟩, ⟨29, "DU/2005/1417"⟩, ⟨30, "DU/2002/2052"⟩, ⟨33, "DU/2008/892"⟩, ⟨33, "DU/2003/1750"⟩, ⟨36, "DU/2006/992"⟩, ⟨49, "DU/2007/1655"⟩, ⟨49, "DU/2004/177"⟩, ⟨50, "DU/2009/1362"⟩, ⟨53, "DU/2008/415"⟩, ⟨53, "DU/2004/1001"⟩, ⟨78, "DU/1996/410"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1706
