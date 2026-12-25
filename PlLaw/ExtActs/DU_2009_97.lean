import PlLaw.Ext

/-! DU/2009/97: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_97
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/230" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/802" => .uchylony
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/1409" => .uchylony
  | "DU/2001/1450" => .uchylony
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/473" => .uchylony
  | "DU/2001/628" => .uchylony
  | "DU/2001/636" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2001/747" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2002/1385" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1154" => .uchylony
  | "DU/2003/1188" => .uchylony
  | "DU/2003/2275" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/145" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/574" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2004/881" => .obowiazujacy
  | "DU/2005/1249" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/289" => .uchylony
  | "DU/2006/1045" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨37, "DU/1982/230"⟩, ⟨38, "DU/1985/49"⟩, ⟨41, "DU/1991/335"⟩, ⟨46, "DU/1991/400"⟩, ⟨55, "DU/1991/444"⟩, ⟨59, "DU/1993/34"⟩, ⟨61, "DU/1994/414"⟩, ⟨64, "DU/1994/600"⟩, ⟨65, "DU/1995/439"⟩, ⟨76, "DU/1995/702"⟩, ⟨91, "DU/1996/622"⟩, ⟨95, "DU/1997/602"⟩, ⟨101, "DU/1997/769"⟩, ⟨108, "DU/1997/724"⟩, ⟨109, "DU/1997/934"⟩, ⟨115, "DU/1997/939"⟩, ⟨118, "DU/1997/926"⟩, ⟨129, "DU/1998/887"⟩, ⟨154, "DU/2000/1250"⟩, ⟨159, "DU/2001/18"⟩, ⟨160, "DU/2001/25"⟩, ⟨181, "DU/2001/44"⟩, ⟨186, "DU/2001/636"⟩, ⟨190, "DU/2001/747"⟩, ⟨192, "DU/2001/811"⟩, ⟨196, "DU/2001/1381"⟩, ⟨204, "DU/2001/1371"⟩, ⟨228, "DU/2002/1112"⟩, ⟨233, "DU/2002/1178"⟩, ⟨239, "DU/2002/1360"⟩, ⟨243, "DU/2003/789"⟩, ⟨271, "DU/2004/287"⟩, ⟨281, "DU/2004/880"⟩, ⟨282, "DU/2004/881"⟩, ⟨293, "DU/2004/1546"⟩, ⟨316, "DU/2005/1249"⟩, ⟨320, "DU/2005/1485"⟩, ⟨321, "DU/2005/1537"⟩, ⟨340, "DU/2006/708"⟩, ⟨343, "DU/2006/1045"⟩, ⟨344, "DU/2006/1200"⟩, ⟨351, "DU/2007/331"⟩, ⟨368, "DU/1990/95"⟩, ⟨375, "DU/1995/702"⟩, ⟨376, "DU/1995/702"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/1807"⟩, ⟨47, "DU/1991/442"⟩, ⟨60, "DU/1994/96"⟩, ⟨138, "DU/1999/802"⟩, ⟨146, "DU/1999/1178"⟩, ⟨184, "DU/2001/473"⟩, ⟨185, "DU/2001/628"⟩, ⟨191, "DU/2001/679"⟩, ⟨201, "DU/2001/1409"⟩, ⟨220, "DU/2001/1450"⟩, ⟨242, "DU/2002/1385"⟩, ⟨246, "DU/2003/1151"⟩, ⟨253, "DU/2003/1154"⟩, ⟨262, "DU/2003/1188"⟩, ⟨267, "DU/2004/145"⟩, ⟨268, "DU/2003/2275"⟩, ⟨277, "DU/2004/574"⟩, ⟨294, "DU/2004/1808"⟩, ⟨303, "DU/2004/1800"⟩, ⟨313, "DU/2005/289"⟩, ⟨362, "DU/1999/1178"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_97
