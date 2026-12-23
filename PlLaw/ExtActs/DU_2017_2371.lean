import PlLaw.Ext

/-! DU/2017/2371: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_2371
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/1080" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/804" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/143" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2016/1082" => .uchylony
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/2140" => .obowiazujacy
  | "DU/2016/2176" => .obowiazujacy
  | "DU/2017/1909" => .obowiazujacy
  | "DU/2018/1532" => .obowiazujacy
  | "DU/2018/2161" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1982/19"⟩, ⟨2, "DU/1982/19"⟩, ⟨3, "DU/1982/19"⟩, ⟨4, "DU/1982/19"⟩, ⟨5, "DU/1994/163"⟩, ⟨6, "DU/1994/36"⟩, ⟨8, "DU/1994/214"⟩, ⟨11, "DU/2009/1240"⟩, ⟨12, "DU/2009/1240"⟩, ⟨12, "DU/1981/101"⟩, ⟨18, "DU/1997/1080"⟩, ⟨26, "DU/2009/1240"⟩, ⟨31, "DU/2009/1240"⟩, ⟨40, "DU/2009/1240"⟩, ⟨41, "DU/2009/1240"⟩, ⟨45, "DU/2000/306"⟩, ⟨46, "DU/1982/19"⟩, ⟨47, "DU/2011/1039"⟩, ⟨56, "DU/1997/152"⟩, ⟨57, "DU/2011/1039"⟩, ⟨63, "DU/2006/1121"⟩, ⟨65, "DU/2001/627"⟩, ⟨65, "DU/2009/1070"⟩, ⟨68, "DU/2001/627"⟩, ⟨70, "DU/2009/1540"⟩, ⟨73, "DU/2009/1540"⟩, ⟨74, "DU/2015/1916"⟩, ⟨76, "DU/2016/2176"⟩, ⟨76, "DU/1997/557"⟩, ⟨78, "DU/2016/2176"⟩, ⟨80, "DU/2016/2140"⟩, ⟨86, "DU/2006/1199"⟩, ⟨87, "DU/2009/1240"⟩, ⟨88, "DU/2009/1240"⟩, ⟨89, "DU/2009/1240"⟩, ⟨91, "DU/2016/1202"⟩, ⟨94, "DU/2004/2135"⟩, ⟨98, "DU/2015/143"⟩, ⟨102, "DU/2009/1240"⟩, ⟨108, "DU/1996/561"⟩, ⟨109, "DU/2009/1240"⟩, ⟨113, "DU/2008/1656"⟩, ⟨114, "DU/1998/887"⟩, ⟨115, "DU/1994/163"⟩, ⟨116, "DU/1997/152"⟩, ⟨120, "DU/2000/306"⟩, ⟨128, "DU/2011/13"⟩, ⟨134, "DU/2014/1863"⟩, ⟨139, "DU/2015/1240"⟩, ⟨140, "DU/2015/1916"⟩, ⟨146, "DU/2017/1909"⟩, ⟨147, "DU/2018/1532"⟩, ⟨152, "DU/2018/2161"⟩, ⟨155, "DU/2009/1240"⟩, ⟨157, "DU/2009/1240"⟩, ⟨159, "DU/2009/1240"⟩, ⟨160, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2005/1365"⟩, ⟨47, "DU/2004/1001"⟩, ⟨59, "DU/2004/1001"⟩, ⟨61, "DU/2004/1001"⟩, ⟨80, "DU/2001/804"⟩, ⟨82, "DU/2001/804"⟩, ⟨92, "DU/2005/1365"⟩, ⟨111, "DU/1967/220"⟩, ⟨121, "DU/2004/1001"⟩, ⟨143, "DU/2016/1082"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_2371
