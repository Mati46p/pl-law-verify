import PlLaw.Ext

/-! DU/2018/2243: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2243
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/1153" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/1925" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1992/86"⟩, ⟨6, "DU/1997/939"⟩, ⟨17, "DU/1997/938"⟩, ⟨18, "DU/1997/940"⟩, ⟨21, "DU/2000/718"⟩, ⟨28, "DU/2004/1546"⟩, ⟨44, "DU/2005/1537"⟩, ⟨53, "DU/2005/1538"⟩, ⟨67, "DU/2006/1119"⟩, ⟨100, "DU/2007/331"⟩, ⟨107, "DU/2012/855"⟩, ⟨108, "DU/2011/1175"⟩, ⟨114, "DU/2015/238"⟩, ⟨135, "DU/2015/1513"⟩, ⟨136, "DU/2015/1348"⟩, ⟨140, "DU/2015/1844"⟩, ⟨141, "DU/2015/1925"⟩, ⟨144, "DU/2016/996"⟩, ⟨153, "DU/2016/2259"⟩, ⟨154, "DU/2017/1089"⟩, ⟨162, "DU/2017/2486"⟩, ⟨172, "DU/1974/141"⟩, ⟨196, "DU/2009/1240"⟩, ⟨206, "DU/2009/1240"⟩, ⟨249, "DU/2003/1153"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2243
