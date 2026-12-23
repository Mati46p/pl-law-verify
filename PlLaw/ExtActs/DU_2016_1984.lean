import PlLaw.Ext

/-! DU/2016/1984: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1984
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/804" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/728" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2015/1310" => .obowiazujacy
  | "DU/2016/1082" => .uchylony
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2017/1491" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/1774" => .obowiazujacy
  | "DU/2017/1971" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1982/19"⟩, ⟨2, "DU/1982/19"⟩, ⟨3, "DU/1982/19"⟩, ⟨4, "DU/1994/163"⟩, ⟨5, "DU/2011/1039"⟩, ⟨14, "DU/1997/152"⟩, ⟨15, "DU/2011/1039"⟩, ⟨17, "DU/1994/36"⟩, ⟨18, "DU/1994/214"⟩, ⟨20, "DU/2001/627"⟩, ⟨20, "DU/2009/1070"⟩, ⟨23, "DU/2001/627"⟩, ⟨24, "DU/2006/1199"⟩, ⟨28, "DU/2009/1240"⟩, ⟨30, "DU/2014/1863"⟩, ⟨31, "DU/2014/1863"⟩, ⟨32, "DU/2014/1863"⟩, ⟨41, "DU/2016/2261"⟩, ⟨44, "DU/2009/1240"⟩, ⟨46, "DU/1996/561"⟩, ⟨47, "DU/1996/561"⟩, ⟨48, "DU/2009/1240"⟩, ⟨51, "DU/2009/1240"⟩, ⟨53, "DU/2008/1459"⟩, ⟨56, "DU/2009/1240"⟩, ⟨59, "DU/2009/1240"⟩, ⟨62, "DU/2009/1240"⟩, ⟨65, "DU/2009/1240"⟩, ⟨68, "DU/2009/1240"⟩, ⟨77, "DU/2009/1240"⟩, ⟨78, "DU/2009/1240"⟩, ⟨79, "DU/2011/814"⟩, ⟨81, "DU/2005/728"⟩, ⟨83, "DU/1993/34"⟩, ⟨85, "DU/2009/1240"⟩, ⟨86, "DU/2017/1971"⟩, ⟨88, "DU/2017/1774"⟩, ⟨89, "DU/2017/1774"⟩, ⟨90, "DU/2004/2135"⟩, ⟨90, "DU/2017/1774"⟩, ⟨96, "DU/1995/439"⟩, ⟨103, "DU/2017/59"⟩, ⟨104, "DU/2017/59"⟩, ⟨107, "DU/2017/59"⟩, ⟨110, "DU/2009/1240"⟩, ⟨112, "DU/2016/195"⟩, ⟨112, "DU/2011/887"⟩, ⟨112, "DU/2014/1863"⟩, ⟨116, "DU/2009/1240"⟩, ⟨117, "DU/2009/1240"⟩, ⟨118, "DU/2009/1240"⟩, ⟨119, "DU/2009/1240"⟩, ⟨121, "DU/1994/163"⟩, ⟨122, "DU/1997/152"⟩, ⟨127, "DU/2009/1240"⟩, ⟨128, "DU/2011/814"⟩, ⟨133, "DU/2014/1863"⟩, ⟨138, "DU/2015/1310"⟩, ⟨142, "DU/2017/1491"⟩, ⟨147, "DU/2017/1529"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/2005/1365"⟩, ⟨16, "DU/2004/1001"⟩, ⟨34, "DU/2001/804"⟩, ⟨126, "DU/2004/1001"⟩, ⟨139, "DU/2016/1082"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1984
