import PlLaw.Ext

/-! DU/2009/1540: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1540
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1993/211" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/176" => .uchylony
  | "DU/2000/271" => .uchylony
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/86" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/665" => .uchylony
  | "DU/2003/1503" => .uchylony
  | "DU/2003/1505" => .uchylony
  | "DU/2003/774" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/2407" => .obowiazujacy
  | "DU/2004/2531" => .uchylony
  | "DU/2004/27" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/65" => .uchylony
  | "DU/2005/1019" => .uchylony
  | "DU/2005/1111" => .obowiazujacy
  | "DU/2005/1314" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1954" => .uchylony
  | "DU/2005/1997" => .uchylony
  | "DU/2005/60" => .uchylony
  | "DU/2006/1585" => .uchylony
  | "DU/2006/1832" => .obowiazujacy
  | "DU/2007/1095" => .uchylony
  | "DU/2007/277" => .uchylony
  | "DU/2007/331" => .obowiazujacy
  | "DU/2007/437" => .uchylony
  | "DU/2007/765" => .uchylony
  | "DU/2008/1112" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨44, "DU/2000/1037"⟩, ⟨47, "DU/2000/1037"⟩, ⟨48, "DU/1997/926"⟩, ⟨62, "DU/1997/553"⟩, ⟨149, "DU/2002/1679"⟩, ⟨149, "DU/2004/2407"⟩, ⟨149, "DU/2005/1314"⟩, ⟨200, "DU/1997/926"⟩, ⟨590, "DU/1997/926"⟩, ⟨638, "DU/1997/926"⟩, ⟨640, "DU/1966/151"⟩, ⟨643, "DU/1990/179"⟩, ⟨646, "DU/1990/462"⟩, ⟨647, "DU/1991/350"⟩, ⟨653, "DU/1993/34"⟩, ⟨656, "DU/1993/211"⟩, ⟨657, "DU/1997/553"⟩, ⟨662, "DU/1997/557"⟩, ⟨663, "DU/1997/939"⟩, ⟨664, "DU/1997/943"⟩, ⟨665, "DU/1999/930"⟩, ⟨682, "DU/2000/1099"⟩, ⟨690, "DU/2001/86"⟩, ⟨690, "DU/2003/774"⟩, ⟨690, "DU/2006/1832"⟩, ⟨691, "DU/2001/1189"⟩, ⟨692, "DU/2002/1204"⟩, ⟨693, "DU/2002/1661"⟩, ⟨694, "DU/2004/535"⟩, ⟨695, "DU/2004/1546"⟩, ⟨699, "DU/2005/1111"⟩, ⟨699, "DU/2006/1832"⟩, ⟨699, "DU/2007/331"⟩, ⟨699, "DU/2008/1112"⟩, ⟨700, "DU/2005/1538"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨48, "DU/2005/60"⟩, ⟨201, "DU/2007/1095"⟩, ⟨201, "DU/2004/1807"⟩, ⟨640, "DU/2005/1954"⟩, ⟨643, "DU/2007/277"⟩, ⟨646, "DU/2005/1997"⟩, ⟨647, "DU/2000/176"⟩, ⟨648, "DU/2004/65"⟩, ⟨648, "DU/1991/442"⟩, ⟨653, "DU/2004/2531"⟩, ⟨656, "DU/2003/1503"⟩, ⟨663, "DU/2002/665"⟩, ⟨664, "DU/2007/437"⟩, ⟨665, "DU/2007/765"⟩, ⟨681, "DU/2000/271"⟩, ⟨682, "DU/2005/1019"⟩, ⟨683, "DU/2003/1505"⟩, ⟨683, "DU/2000/1216"⟩, ⟨690, "DU/2004/1808"⟩, ⟨691, "DU/2006/1585"⟩, ⟨696, "DU/2007/1095"⟩, ⟨696, "DU/2004/1807"⟩, ⟨701, "DU/2009/1323"⟩, ⟨792, "DU/2004/27"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1540
