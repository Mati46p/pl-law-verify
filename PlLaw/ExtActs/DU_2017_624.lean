import PlLaw.Ext

/-! DU/2017/624: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_624
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/80" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/82" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2002/1682" => .obowiazujacy
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/2273" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/2507" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2004/897" => .obowiazujacy
  | "DU/2004/963" => .obowiazujacy
  | "DU/2005/1418" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2006/1381" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2007/427" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2009/799" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2015/1130" => .obowiazujacy
  | "DU/2015/1419" => .obowiazujacy
  | "DU/2015/1888" => .obowiazujacy
  | "DU/2015/308" => .uchylony
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/585" => .obowiazujacy
  | "DU/2017/623" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/623"⟩, ⟨1, "DU/1982/80"⟩, ⟨5, "DU/1982/147"⟩, ⟨6, "DU/1984/268"⟩, ⟨7, "DU/1991/24"⟩, ⟨12, "DU/1991/31"⟩, ⟨13, "DU/1991/444"⟩, ⟨16, "DU/1991/464"⟩, ⟨45, "DU/1992/86"⟩, ⟨53, "DU/1993/82"⟩, ⟨57, "DU/1995/433"⟩, ⟨58, "DU/1997/741"⟩, ⟨62, "DU/1997/943"⟩, ⟨65, "DU/2000/983"⟩, ⟨72, "DU/2001/44"⟩, ⟨73, "DU/2002/1682"⟩, ⟨74, "DU/2003/592"⟩, ⟨83, "DU/2003/2255"⟩, ⟨84, "DU/2003/2273"⟩, ⟨87, "DU/2004/76"⟩, ⟨96, "DU/2003/2221"⟩, ⟨123, "DU/2004/386"⟩, ⟨157, "DU/2004/593"⟩, ⟨163, "DU/2004/963"⟩, ⟨168, "DU/2004/897"⟩, ⟨186, "DU/2004/2507"⟩, ⟨189, "DU/2005/1418"⟩, ⟨190, "DU/2006/1199"⟩, ⟨191, "DU/2006/1200"⟩, ⟨192, "DU/2006/1381"⟩, ⟨208, "DU/2006/1635"⟩, ⟨209, "DU/2007/427"⟩, ⟨210, "DU/2007/1378"⟩, ⟨211, "DU/2008/634"⟩, ⟨223, "DU/2009/799"⟩, ⟨230, "DU/2010/619"⟩, ⟨240, "DU/2015/349"⟩, ⟨248, "DU/2015/478"⟩, ⟨254, "DU/2015/1130"⟩, ⟨275, "DU/2016/195"⟩, ⟨276, "DU/2016/585"⟩, ⟨279, "DU/2016/2259"⟩, ⟨361, "DU/1974/141"⟩, ⟨367, "DU/2003/844"⟩, ⟨382, "DU/2004/386"⟩, ⟨393, "DU/1974/141"⟩, ⟨395, "DU/2015/1419"⟩, ⟨396, "DU/2015/1888"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨237, "DU/2015/308"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_624
