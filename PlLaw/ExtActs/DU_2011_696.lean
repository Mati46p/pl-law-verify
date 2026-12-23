import PlLaw.Ext

/-! DU/2011/696: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_696
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/628" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/1188" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2702" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2004/2135"⟩, ⟨12, "DU/2001/1381"⟩, ⟨13, "DU/2004/2135"⟩, ⟨19, "DU/2004/2135"⟩, ⟨21, "DU/2001/1381"⟩, ⟨23, "DU/2018/649"⟩, ⟨29, "DU/2001/1381"⟩, ⟨31, "DU/2001/1381"⟩, ⟨32, "DU/2004/2135"⟩, ⟨35, "DU/2004/2135"⟩, ⟨36, "DU/2018/646"⟩, ⟨37, "DU/2004/2135"⟩, ⟨38, "DU/2011/657"⟩, ⟨39, "DU/2018/649"⟩, ⟨40, "DU/2006/1225"⟩, ⟨41, "DU/2004/2135"⟩, ⟨42, "DU/2004/2135"⟩, ⟨43, "DU/2004/2135"⟩, ⟨45, "DU/2004/2135"⟩, ⟨48, "DU/2004/2135"⟩, ⟨49, "DU/2004/2135"⟩, ⟨52, "DU/2001/1381"⟩, ⟨56, "DU/2004/2135"⟩, ⟨97, "DU/2005/1485"⟩, ⟨99, "DU/2002/1679"⟩, ⟨114, "DU/2001/1381"⟩, ⟨117, "DU/2001/1381"⟩, ⟨123, "DU/2001/1381"⟩, ⟨126, "DU/2001/1381"⟩, ⟨127, "DU/2001/1381"⟩, ⟨137, "DU/2001/1381"⟩, ⟨137, "DU/2006/1225"⟩, ⟨141, "DU/2001/1381"⟩, ⟨143, "DU/2006/1225"⟩, ⟨164, "DU/2001/1381"⟩, ⟨202, "DU/2000/1188"⟩, ⟨248, "DU/1960/168"⟩, ⟨253, "DU/2002/1679"⟩, ⟨255, "DU/2002/1679"⟩, ⟨337, "DU/2011/657"⟩, ⟨353, "DU/2000/1188"⟩, ⟨363, "DU/1997/553"⟩, ⟨397, "DU/2001/1381"⟩, ⟨404, "DU/2001/1381"⟩, ⟨406, "DU/1960/168"⟩, ⟨412, "DU/1997/553"⟩, ⟨445, "DU/2004/535"⟩, ⟨617, "DU/2011/657"⟩, ⟨623, "DU/1993/211"⟩, ⟨627, "DU/1960/168"⟩, ⟨628, "DU/1960/168"⟩, ⟨629, "DU/1960/168"⟩, ⟨636, "DU/2001/1381"⟩, ⟨646, "DU/2000/1188"⟩, ⟨654, "DU/2004/2702"⟩, ⟨678, "DU/2001/1381"⟩, ⟨680, "DU/2001/1381"⟩, ⟨682, "DU/2001/1381"⟩, ⟨683, "DU/2001/1381"⟩, ⟨691, "DU/2001/1381"⟩, ⟨703, "DU/1998/1118"⟩, ⟨704, "DU/1998/1118"⟩, ⟨707, "DU/1993/211"⟩, ⟨758, "DU/1993/211"⟩, ⟨765, "DU/1993/211"⟩, ⟨806, "DU/2011/657"⟩, ⟨812, "DU/2001/1381"⟩, ⟨902, "DU/2011/657"⟩, ⟨917, "DU/2009/417"⟩, ⟨919, "DU/1960/168"⟩, ⟨934, "DU/1960/168"⟩, ⟨940, "DU/2011/657"⟩, ⟨944, "DU/2001/1381"⟩, ⟨956, "DU/2001/1381"⟩, ⟨964, "DU/2001/1381"⟩, ⟨965, "DU/2001/1381"⟩, ⟨1022, "DU/2001/1381"⟩, ⟨1022, "DU/2005/1485"⟩, ⟨1036, "DU/1997/628"⟩, ⟨1046, "DU/2001/1381"⟩, ⟨1051, "DU/2001/1381"⟩, ⟨1075, "DU/2001/1381"⟩, ⟨1121, "DU/2001/1381"⟩, ⟨1221, "DU/1997/553"⟩, ⟨1225, "DU/2011/1039"⟩, ⟨1226, "DU/2011/1039"⟩, ⟨1231, "DU/2011/1039"⟩, ⟨1237, "DU/2011/1039"⟩, ⟨1289, "DU/1966/151"⟩, ⟨1307, "DU/1997/553"⟩, ⟨1320, "DU/2001/1381"⟩, ⟨1355, "DU/2001/1381"⟩, ⟨1356, "DU/2001/1381"⟩, ⟨1397, "DU/2001/1381"⟩, ⟨1397, "DU/2006/1225"⟩, ⟨1402, "DU/2010/1116"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_696
