import PlLaw.Ext

/-! DU/2017/791: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_791
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2015/641" => .uchylony
  | "DU/2016/1047" => .uchylony
  | "DU/2016/1224" => .uchylony
  | "DU/2016/1578" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1636" => .uchylony
  | "DU/2016/1639" => .uchylony
  | "DU/2016/1896" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/1988" => .uchylony
  | "DU/2016/1997" => .obowiazujacy
  | "DU/2016/2171" => .uchylony
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/299" => .uchylony
  | "DU/2016/615" => .obowiazujacy
  | "DU/2016/719" => .uchylony
  | "DU/2016/831" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/196" => .uchylony
  | "DU/2017/220" => .uchylony
  | "DU/2017/245" => .obowiazujacy
  | "DU/2017/452" => .obowiazujacy
  | "DU/2017/724" => .obowiazujacy
  | "DU/2017/768" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1948"⟩, ⟨0, "DU/2016/1997"⟩, ⟨0, "DU/2017/724"⟩, ⟨0, "DU/2017/768"⟩, ⟨0, "DU/2005/1538"⟩, ⟨112, "DU/2016/2255"⟩, ⟨112, "DU/2017/61"⟩, ⟨112, "DU/2017/245"⟩, ⟨112, "DU/1994/591"⟩, ⟨113, "DU/1994/627"⟩, ⟨114, "DU/1997/348"⟩, ⟨115, "DU/1997/939"⟩, ⟨116, "DU/2016/1579"⟩, ⟨116, "DU/2016/2255"⟩, ⟨116, "DU/2016/2260"⟩, ⟨116, "DU/2000/1037"⟩, ⟨117, "DU/2016/831"⟩, ⟨117, "DU/2016/904"⟩, ⟨117, "DU/2016/1948"⟩, ⟨117, "DU/2017/724"⟩, ⟨117, "DU/2017/768"⟩, ⟨117, "DU/2000/1099"⟩, ⟨122, "DU/2016/615"⟩, ⟨122, "DU/2016/1948"⟩, ⟨122, "DU/2017/768"⟩, ⟨123, "DU/2016/1997"⟩, ⟨123, "DU/2001/1351"⟩, ⟨124, "DU/2016/2260"⟩, ⟨124, "DU/2016/2261"⟩, ⟨124, "DU/2003/535"⟩, ⟨127, "DU/2016/1948"⟩, ⟨127, "DU/2016/2260"⟩, ⟨127, "DU/2017/724"⟩, ⟨127, "DU/2017/768"⟩, ⟨127, "DU/2004/1546"⟩, ⟨128, "DU/2017/452"⟩, ⟨128, "DU/2017/724"⟩, ⟨128, "DU/2005/1539"⟩, ⟨138, "DU/2017/724"⟩, ⟨138, "DU/2006/1119"⟩, ⟨141, "DU/2016/996"⟩, ⟨141, "DU/2016/1997"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1636"⟩, ⟨112, "DU/2016/1047"⟩, ⟨113, "DU/2015/641"⟩, ⟨114, "DU/2017/220"⟩, ⟨115, "DU/2016/1988"⟩, ⟨116, "DU/2016/1578"⟩, ⟨117, "DU/2016/719"⟩, ⟨122, "DU/2016/299"⟩, ⟨122, "DU/2000/1216"⟩, ⟨123, "DU/2016/1224"⟩, ⟨124, "DU/2016/2171"⟩, ⟨127, "DU/2016/1896"⟩, ⟨128, "DU/2016/1639"⟩, ⟨138, "DU/2017/196"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_791
