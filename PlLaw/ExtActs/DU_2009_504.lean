import PlLaw.Ext

/-! DU/2009/504: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_504
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1982/228" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/625" => .uchylony
  | "DU/1996/113" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/680" => .uchylony
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1999/549" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/123" => .uchylony
  | "DU/2002/109" => .uchylony
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2002/926" => .uchylony
  | "DU/2004/525" => .uchylony
  | "DU/2005/1221" => .uchylony
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2005/2104" => .uchylony
  | "DU/2005/909" => .uchylony
  | "DU/2006/1118" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2007/1675" => .uchylony
  | "DU/2007/277" => .uchylony
  | "DU/2007/663" => .uchylony
  | "DU/2007/665" => .obowiazujacy
  | "DU/2007/756" => .uchylony
  | "DU/2007/921" => .uchylony
  | "DU/2008/1055" => .obowiazujacy
  | "DU/2008/1112" => .obowiazujacy
  | "DU/2008/1200" => .uchylony
  | "DU/2008/1344" => .obowiazujacy
  | "DU/2008/1651" => .obowiazujacy
  | "DU/2008/848" => .uchylony
  | "DU/2008/888" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨31, "DU/2006/708"⟩, ⟨31, "DU/2008/1055"⟩, ⟨31, "DU/2008/1112"⟩, ⟨31, "DU/1997/740"⟩, ⟨38, "DU/1960/168"⟩, ⟨127, "DU/1997/740"⟩, ⟨135, "DU/1997/740"⟩, ⟨217, "DU/1994/414"⟩, ⟨422, "DU/1999/549"⟩, ⟨431, "DU/2008/1344"⟩, ⟨431, "DU/2008/1651"⟩, ⟨431, "DU/2001/1148"⟩, ⟨432, "DU/1997/555"⟩, ⟨434, "DU/2008/888"⟩, ⟨434, "DU/1971/114"⟩, ⟨435, "DU/1971/114"⟩, ⟨442, "DU/1990/179"⟩, ⟨446, "DU/1991/493"⟩, ⟨448, "DU/1997/553"⟩, ⟨452, "DU/1997/557"⟩, ⟨453, "DU/2002/1661"⟩, ⟨457, "DU/2005/1399"⟩, ⟨460, "DU/2007/665"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨26, "DU/1995/625"⟩, ⟨31, "DU/2005/1221"⟩, ⟨38, "DU/2000/1071"⟩, ⟨113, "DU/2002/109"⟩, ⟨113, "DU/1982/228"⟩, ⟨151, "DU/1982/228"⟩, ⟨217, "DU/2006/1118"⟩, ⟨284, "DU/2002/926"⟩, ⟨284, "DU/1997/883"⟩, ⟨422, "DU/2004/525"⟩, ⟨431, "DU/2008/848"⟩, ⟨434, "DU/2007/756"⟩, ⟨442, "DU/2007/277"⟩, ⟨446, "DU/2001/123"⟩, ⟨447, "DU/2007/1675"⟩, ⟨447, "DU/2008/1200"⟩, ⟨447, "DU/1996/113"⟩, ⟨454, "DU/2005/2104"⟩, ⟨457, "DU/2007/921"⟩, ⟨460, "DU/2005/909"⟩, ⟨460, "DU/2007/663"⟩, ⟨460, "DU/1997/680"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_504
