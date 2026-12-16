import PlLaw.Ext

/-! DU/2017/2371: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_2371
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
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
def okRefs : List ExtRef := [⟨1, "DU/1982/19"⟩, ⟨2, "DU/1982/19"⟩, ⟨3, "DU/1982/19"⟩, ⟨4, "DU/1982/19"⟩, ⟨5, "DU/1994/163"⟩, ⟨6, "DU/1994/36"⟩, ⟨8, "DU/1994/214"⟩, ⟨12, "DU/2009/1240"⟩, ⟨12, "DU/1981/101"⟩, ⟨18, "DU/1997/1080"⟩, ⟨26, "DU/2009/1240"⟩, ⟨31, "DU/2009/1240"⟩, ⟨39, "DU/2009/1240"⟩, ⟨40, "DU/2009/1240"⟩, ⟨44, "DU/2000/306"⟩, ⟨45, "DU/1982/19"⟩, ⟨46, "DU/2011/1039"⟩, ⟨55, "DU/1997/152"⟩, ⟨56, "DU/2011/1039"⟩, ⟨62, "DU/2006/1121"⟩, ⟨64, "DU/2001/627"⟩, ⟨64, "DU/2009/1070"⟩, ⟨67, "DU/2001/627"⟩, ⟨69, "DU/2009/1540"⟩, ⟨72, "DU/2009/1540"⟩, ⟨73, "DU/2015/1916"⟩, ⟨75, "DU/2016/2176"⟩, ⟨75, "DU/1997/557"⟩, ⟨79, "DU/2016/2140"⟩, ⟨85, "DU/2006/1199"⟩, ⟨86, "DU/2009/1240"⟩, ⟨87, "DU/2009/1240"⟩, ⟨88, "DU/2009/1240"⟩, ⟨90, "DU/2016/1202"⟩, ⟨93, "DU/2004/2135"⟩, ⟨97, "DU/2015/143"⟩, ⟨101, "DU/2009/1240"⟩, ⟨107, "DU/1996/561"⟩, ⟨108, "DU/2009/1240"⟩, ⟨112, "DU/2008/1656"⟩, ⟨113, "DU/1998/887"⟩, ⟨114, "DU/1994/163"⟩, ⟨115, "DU/1997/152"⟩, ⟨119, "DU/2000/306"⟩, ⟨127, "DU/2011/13"⟩, ⟨133, "DU/2014/1863"⟩, ⟨138, "DU/2015/1240"⟩, ⟨139, "DU/2015/1916"⟩, ⟨145, "DU/2017/1909"⟩, ⟨146, "DU/2018/1532"⟩, ⟨151, "DU/2018/2161"⟩, ⟨154, "DU/2009/1240"⟩, ⟨156, "DU/2009/1240"⟩, ⟨158, "DU/2009/1240"⟩, ⟨159, "DU/2009/1240"⟩, ⟨162, "DU/1994/163"⟩, ⟨162, "DU/2015/1916"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2005/1365"⟩, ⟨46, "DU/2004/1001"⟩, ⟨58, "DU/2004/1001"⟩, ⟨60, "DU/2004/1001"⟩, ⟨79, "DU/2001/804"⟩, ⟨81, "DU/2001/804"⟩, ⟨91, "DU/2005/1365"⟩, ⟨120, "DU/2004/1001"⟩, ⟨142, "DU/2016/1082"⟩, ⟨162, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_2371
