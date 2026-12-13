import PlLaw.Ext

/-! DU/2009/545: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_545
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/446" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/384" => .uchylony
  | "DU/1994/415" => .uchylony
  | "DU/1995/18" => .uchylony
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/690" => .obowiazujacy
  | "DU/2000/1070" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/907" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2002/665" => .uchylony
  | "DU/2003/1115" => .uchylony
  | "DU/2003/1116" => .uchylony
  | "DU/2003/1689" => .uchylony
  | "DU/2003/2124" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2004/1262" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2004/870" => .obowiazujacy
  | "DU/2005/491" => .uchylony
  | "DU/2005/684" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2006/823" => .uchylony
  | "DU/2006/971" => .obowiazujacy
  | "DU/2007/1655" => .uchylony
  | "DU/2007/474" => .uchylony
  | "DU/2008/1214" => .uchylony
  | "DU/2008/1315" => .obowiazujacy
  | "DU/2009/309" => .obowiazujacy
  | "DU/2009/434" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/484"⟩, ⟨32, "DU/2003/594"⟩, ⟨32, "DU/2003/2124"⟩, ⟨32, "DU/2004/870"⟩, ⟨32, "DU/2006/1119"⟩, ⟨42, "DU/1992/86"⟩, ⟨45, "DU/2008/1315"⟩, ⟨45, "DU/2009/434"⟩, ⟨48, "DU/1995/654"⟩, ⟨56, "DU/1996/32"⟩, ⟨57, "DU/1997/939"⟩, ⟨58, "DU/1999/690"⟩, ⟨58, "DU/2001/907"⟩, ⟨59, "DU/2001/27"⟩, ⟨60, "DU/2002/1922"⟩, ⟨65, "DU/2005/684"⟩, ⟨65, "DU/2006/971"⟩, ⟨65, "DU/2007/1104"⟩, ⟨65, "DU/2008/1181"⟩, ⟨66, "DU/2006/1844"⟩, ⟨66, "DU/2009/309"⟩, ⟨71, "DU/2008/1315"⟩, ⟨71, "DU/2009/434"⟩, ⟨88, "DU/1992/86"⟩, ⟨89, "DU/1992/86"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2003/1689"⟩, ⟨42, "DU/2000/654"⟩, ⟨45, "DU/2007/474"⟩, ⟨45, "DU/2008/1214"⟩, ⟨45, "DU/1995/18"⟩, ⟨48, "DU/2000/1070"⟩, ⟨56, "DU/2003/1115"⟩, ⟨57, "DU/2002/665"⟩, ⟨59, "DU/2003/1116"⟩, ⟨61, "DU/2007/1655"⟩, ⟨61, "DU/2004/177"⟩, ⟨64, "DU/2005/491"⟩, ⟨71, "DU/2007/474"⟩, ⟨71, "DU/2008/1214"⟩, ⟨71, "DU/1995/18"⟩, ⟨73, "DU/1991/446"⟩, ⟨73, "DU/1994/384"⟩, ⟨73, "DU/1994/415"⟩, ⟨88, "DU/2000/654"⟩, ⟨95, "DU/2004/1262"⟩, ⟨95, "DU/2006/823"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_545
