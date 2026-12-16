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
  | "DU/2015/308" => .uchylony
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/585" => .obowiazujacy
  | "DU/2017/623" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/623"⟩, ⟨1, "DU/1982/80"⟩, ⟨4, "DU/1982/147"⟩, ⟨5, "DU/1984/268"⟩, ⟨6, "DU/1991/24"⟩, ⟨11, "DU/1991/31"⟩, ⟨12, "DU/1991/444"⟩, ⟨15, "DU/1991/464"⟩, ⟨44, "DU/1992/86"⟩, ⟨52, "DU/1993/82"⟩, ⟨55, "DU/1995/433"⟩, ⟨56, "DU/1997/741"⟩, ⟨60, "DU/1997/943"⟩, ⟨63, "DU/2000/983"⟩, ⟨70, "DU/2001/44"⟩, ⟨71, "DU/2002/1682"⟩, ⟨72, "DU/2003/592"⟩, ⟨81, "DU/2003/2255"⟩, ⟨82, "DU/2003/2273"⟩, ⟨85, "DU/2004/76"⟩, ⟨94, "DU/2003/2221"⟩, ⟨125, "DU/2004/386"⟩, ⟨154, "DU/2004/593"⟩, ⟨160, "DU/2004/963"⟩, ⟨165, "DU/2004/897"⟩, ⟨178, "DU/2004/2507"⟩, ⟨181, "DU/2005/1418"⟩, ⟨182, "DU/2006/1199"⟩, ⟨183, "DU/2006/1200"⟩, ⟨184, "DU/2006/1381"⟩, ⟨200, "DU/2006/1635"⟩, ⟨201, "DU/2007/427"⟩, ⟨202, "DU/2007/1378"⟩, ⟨203, "DU/2008/634"⟩, ⟨215, "DU/2009/799"⟩, ⟨222, "DU/2010/619"⟩, ⟨232, "DU/2015/349"⟩, ⟨240, "DU/2015/478"⟩, ⟨246, "DU/2015/1130"⟩, ⟨267, "DU/2016/195"⟩, ⟨268, "DU/2016/585"⟩, ⟨271, "DU/2016/2259"⟩, ⟨340, "DU/1974/141"⟩, ⟨346, "DU/2003/844"⟩, ⟨360, "DU/2004/386"⟩, ⟨371, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨229, "DU/2015/308"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_624
