import PlLaw.Ext

/-! DU/2014/768: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_768
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/475" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2001/42" => .obowiazujacy
  | "DU/2001/906" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1154" => .uchylony
  | "DU/2003/1936" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/622" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2007/589" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2009/649" => .uchylony
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2010/996" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/213" => .uchylony
  | "DU/2012/1137" => .uchylony
  | "DU/2012/404" => .uchylony
  | "DU/2012/572" => .uchylony
  | "DU/2012/647" => .uchylony
  | "DU/2012/951" => .obowiazujacy
  | "DU/2013/1149" => .obowiazujacy
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2013/1393" => .uchylony
  | "DU/2013/1409" => .uchylony
  | "DU/2013/1594" => .uchylony
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/330" => .uchylony
  | "DU/2013/613" => .obowiazujacy
  | "DU/2013/727" => .uchylony
  | "DU/2013/907" => .uchylony
  | "DU/2013/932" => .uchylony
  | "DU/2013/950" => .uchylony
  | "DU/2014/101" => .uchylony
  | "DU/2014/40" => .obowiazujacy
  | "DU/2014/644" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2014/40"⟩, ⟨0, "DU/1994/414"⟩, ⟨22, "DU/2013/613"⟩, ⟨22, "DU/1994/591"⟩, ⟨32, "DU/1996/475"⟩, ⟨54, "DU/1997/602"⟩, ⟨62, "DU/2013/1650"⟩, ⟨62, "DU/2001/42"⟩, ⟨117, "DU/2001/906"⟩, ⟨117, "DU/2010/996"⟩, ⟨118, "DU/2002/1112"⟩, ⟨138, "DU/2003/717"⟩, ⟨143, "DU/2014/644"⟩, ⟨143, "DU/2003/789"⟩, ⟨180, "DU/2013/1289"⟩, ⟨191, "DU/2003/1936"⟩, ⟨204, "DU/2013/1149"⟩, ⟨204, "DU/2004/622"⟩, ⟨208, "DU/2007/589"⟩, ⟨209, "DU/2009/700"⟩, ⟨209, "DU/2010/358"⟩, ⟨209, "DU/2012/951"⟩, ⟨246, "DU/2009/1540"⟩, ⟨261, "DU/2010/675"⟩, ⟨262, "DU/2011/1368"⟩, ⟨312, "DU/1964/296"⟩, ⟨333, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2013/1409"⟩, ⟨22, "DU/2013/330"⟩, ⟨32, "DU/2011/213"⟩, ⟨54, "DU/2012/1137"⟩, ⟨62, "DU/2013/932"⟩, ⟨118, "DU/2013/1393"⟩, ⟨138, "DU/2012/647"⟩, ⟨143, "DU/2013/1594"⟩, ⟨161, "DU/2003/1154"⟩, ⟨180, "DU/2013/950"⟩, ⟨180, "DU/2003/1151"⟩, ⟨203, "DU/2013/907"⟩, ⟨203, "DU/2004/177"⟩, ⟨204, "DU/2013/727"⟩, ⟨207, "DU/2012/572"⟩, ⟨207, "DU/2005/1365"⟩, ⟨208, "DU/2012/404"⟩, ⟨210, "DU/2009/649"⟩, ⟨312, "DU/2014/101"⟩, ⟨333, "DU/1998/94"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_768
