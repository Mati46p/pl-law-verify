import PlLaw.Ext

/-! DU/2019/1655: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1655
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2002/1800" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1411" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2000/1037"⟩, ⟨1, "DU/1964/296"⟩, ⟨1, "DU/1991/350"⟩, ⟨1, "DU/1994/591"⟩, ⟨1, "DU/2002/1800"⟩, ⟨1, "DU/2004/1546"⟩, ⟨1, "DU/2005/1485"⟩, ⟨1, "DU/2009/417"⟩, ⟨1, "DU/2015/238"⟩, ⟨1, "DU/2016/996"⟩, ⟨1, "DU/2016/2259"⟩, ⟨1, "DU/2018/649"⟩, ⟨42, "DU/1964/296"⟩, ⟨44, "DU/1991/91"⟩, ⟨45, "DU/2000/1037"⟩, ⟨51, "DU/1991/350"⟩, ⟨61, "DU/1992/86"⟩, ⟨72, "DU/1993/34"⟩, ⟨73, "DU/1994/591"⟩, ⟨85, "DU/1997/769"⟩, ⟨90, "DU/1997/926"⟩, ⟨97, "DU/2002/1800"⟩, ⟨100, "DU/2003/535"⟩, ⟨104, "DU/2004/1546"⟩, ⟨105, "DU/2005/1398"⟩, ⟨107, "DU/2005/1485"⟩, ⟨111, "DU/2005/1538"⟩, ⟨113, "DU/2000/1037"⟩, ⟨114, "DU/2006/1411"⟩, ⟨117, "DU/2009/417"⟩, ⟨118, "DU/2010/619"⟩, ⟨119, "DU/2011/654"⟩, ⟨131, "DU/2015/238"⟩, ⟨135, "DU/2015/978"⟩, ⟨141, "DU/2015/1272"⟩, ⟨145, "DU/2016/1202"⟩, ⟨146, "DU/2016/996"⟩, ⟨147, "DU/2016/1920"⟩, ⟨150, "DU/2016/2259"⟩, ⟨161, "DU/2017/2486"⟩, ⟨164, "DU/2018/723"⟩, ⟨166, "DU/1991/91"⟩, ⟨169, "DU/2018/649"⟩, ⟨170, "DU/2018/1668"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1655
