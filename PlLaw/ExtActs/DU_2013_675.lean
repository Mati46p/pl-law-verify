import PlLaw.Ext

/-! DU/2013/675: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_675
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1997/1080" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1712" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/674" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2008/1654" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2009/1585" => .uchylony
  | "DU/2009/68" => .uchylony
  | "DU/2010/154" => .uchylony
  | "DU/2010/1700" => .obowiazujacy
  | "DU/2010/1726" => .obowiazujacy
  | "DU/2010/512" => .uchylony
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/593" => .uchylony
  | "DU/2010/615" => .uchylony
  | "DU/2010/617" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/1687" => .uchylony
  | "DU/2011/455" => .obowiazujacy
  | "DU/2011/675" => .uchylony
  | "DU/2011/721" => .uchylony
  | "DU/2012/1544" => .obowiazujacy
  | "DU/2012/572" => .uchylony
  | "DU/2012/621" => .uchylony
  | "DU/2012/742" => .obowiazujacy
  | "DU/2013/666" => .uchylony
  | "DU/2013/667" => .uchylony
  | "DU/2013/672" => .uchylony
  | "DU/2013/674" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1974/141"⟩, ⟨13, "DU/1982/19"⟩, ⟨14, "DU/1990/179"⟩, ⟨18, "DU/1990/462"⟩, ⟨22, "DU/1991/400"⟩, ⟨28, "DU/1994/36"⟩, ⟨31, "DU/1994/214"⟩, ⟨34, "DU/1997/776"⟩, ⟨35, "DU/1997/1080"⟩, ⟨36, "DU/1998/887"⟩, ⟨37, "DU/1999/636"⟩, ⟨49, "DU/2002/676"⟩, ⟨65, "DU/2012/742"⟩, ⟨65, "DU/2012/1544"⟩, ⟨69, "DU/2006/710"⟩, ⟨72, "DU/2006/708"⟩, ⟨75, "DU/2006/1121"⟩, ⟨76, "DU/2008/1654"⟩, ⟨86, "DU/2010/523"⟩, ⟨91, "DU/2011/455"⟩, ⟨91, "DU/2011/1092"⟩, ⟨92, "DU/2010/617"⟩, ⟨92, "DU/2010/1726"⟩, ⟨92, "DU/2011/1092"⟩, ⟨93, "DU/2010/619"⟩, ⟨93, "DU/2011/455"⟩, ⟨94, "DU/2010/1700"⟩, ⟨135, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/94"⟩, ⟨13, "DU/2006/674"⟩, ⟨14, "DU/2011/1687"⟩, ⟨18, "DU/2011/675"⟩, ⟨22, "DU/2009/68"⟩, ⟨28, "DU/2013/666"⟩, ⟨31, "DU/2013/667"⟩, ⟨34, "DU/2011/721"⟩, ⟨36, "DU/2009/1585"⟩, ⟨37, "DU/2010/512"⟩, ⟨45, "DU/2004/1712"⟩, ⟨45, "DU/2001/298"⟩, ⟨49, "DU/2010/154"⟩, ⟨52, "DU/2010/593"⟩, ⟨52, "DU/2003/1750"⟩, ⟨59, "DU/2013/674"⟩, ⟨59, "DU/2004/1001"⟩, ⟨64, "DU/2013/672"⟩, ⟨64, "DU/2004/1807"⟩, ⟨65, "DU/2012/572"⟩, ⟨65, "DU/2005/1365"⟩, ⟨72, "DU/2012/621"⟩, ⟨82, "DU/2009/1323"⟩, ⟨91, "DU/2010/615"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_675
