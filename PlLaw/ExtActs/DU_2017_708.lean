import PlLaw.Ext

/-! DU/2017/708: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_708
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/1997/602"⟩, ⟨8, "DU/2003/789"⟩, ⟨16, "DU/2009/11"⟩, ⟨19, "DU/2004/535"⟩, ⟨23, "DU/2004/535"⟩, ⟨28, "DU/2009/11"⟩, ⟨31, "DU/2009/11"⟩, ⟨33, "DU/1997/602"⟩, ⟨34, "DU/2003/789"⟩, ⟨43, "DU/2009/11"⟩, ⟨62, "DU/2001/1381"⟩, ⟨64, "DU/2009/11"⟩, ⟨78, "DU/2009/11"⟩, ⟨80, "DU/2012/1529"⟩, ⟨85, "DU/2009/11"⟩, ⟨88, "DU/2009/11"⟩, ⟨123, "DU/2006/1410"⟩, ⟨130, "DU/2005/565"⟩, ⟨135, "DU/2009/11"⟩, ⟨137, "DU/2010/618"⟩, ⟨140, "DU/2010/618"⟩, ⟨142, "DU/2001/1371"⟩, ⟨149, "DU/2010/618"⟩, ⟨154, "DU/2004/535"⟩, ⟨166, "DU/2009/11"⟩, ⟨170, "DU/2004/535"⟩, ⟨192, "DU/2001/1371"⟩, ⟨193, "DU/2009/11"⟩, ⟨208, "DU/2009/11"⟩, ⟨213, "DU/2009/11"⟩, ⟨214, "DU/2009/11"⟩, ⟨231, "DU/2004/535"⟩, ⟨235, "DU/2009/11"⟩, ⟨245, "DU/2001/1371"⟩, ⟨262, "DU/2009/11"⟩, ⟨276, "DU/2009/11"⟩, ⟨278, "DU/2009/11"⟩, ⟨280, "DU/2009/11"⟩, ⟨289, "DU/2009/11"⟩, ⟨301, "DU/2009/11"⟩, ⟨303, "DU/2009/11"⟩, ⟨315, "DU/2009/11"⟩, ⟨340, "DU/2001/1371"⟩, ⟨394, "DU/2009/11"⟩, ⟨395, "DU/2009/11"⟩, ⟨417, "DU/2016/1947"⟩, ⟨461, "DU/2001/1381"⟩, ⟨499, "DU/2001/1381"⟩, ⟨500, "DU/2001/1381"⟩, ⟨501, "DU/2001/1381"⟩, ⟨502, "DU/2001/1381"⟩, ⟨503, "DU/2001/1381"⟩, ⟨506, "DU/2001/1381"⟩, ⟨507, "DU/2004/535"⟩, ⟨508, "DU/1964/296"⟩, ⟨510, "DU/2011/1367"⟩, ⟨512, "DU/2001/1381"⟩, ⟨515, "DU/2011/1367"⟩, ⟨516, "DU/1997/555"⟩, ⟨522, "DU/1997/926"⟩, ⟨523, "DU/2001/1381"⟩, ⟨528, "DU/2001/1371"⟩, ⟨531, "DU/2001/1371"⟩, ⟨548, "DU/1997/602"⟩, ⟨575, "DU/2009/11"⟩, ⟨593, "DU/1997/926"⟩, ⟨603, "DU/2016/1947"⟩, ⟨616, "DU/1966/151"⟩, ⟨627, "DU/2001/1148"⟩, ⟨628, "DU/2019/1123"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_708
