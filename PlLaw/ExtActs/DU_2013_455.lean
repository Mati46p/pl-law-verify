import PlLaw.Ext

/-! DU/2013/455: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_455
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2020/425" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨60, "DU/2020/425"⟩, ⟨113, "DU/1960/168"⟩, ⟨142, "DU/2016/542"⟩, ⟨155, "DU/2016/542"⟩, ⟨326, "DU/1960/168"⟩, ⟨336, "DU/2011/322"⟩, ⟨348, "DU/2018/646"⟩, ⟨363, "DU/2004/535"⟩, ⟨370, "DU/2014/827"⟩, ⟨379, "DU/2018/646"⟩, ⟨408, "DU/2005/565"⟩, ⟨561, "DU/1960/168"⟩, ⟨568, "DU/2004/622"⟩, ⟨710, "DU/2006/1225"⟩, ⟨747, "DU/2018/646"⟩, ⟨772, "DU/2005/565"⟩, ⟨803, "DU/2018/646"⟩, ⟨813, "DU/2005/565"⟩, ⟨880, "DU/2016/542"⟩, ⟨953, "DU/2016/542"⟩, ⟨961, "DU/2016/542"⟩, ⟨969, "DU/2002/1360"⟩, ⟨982, "DU/2004/76"⟩, ⟨990, "DU/1960/168"⟩, ⟨1024, "DU/2016/542"⟩, ⟨1101, "DU/2005/565"⟩, ⟨1111, "DU/2018/646"⟩, ⟨1136, "DU/2005/565"⟩, ⟨1167, "DU/2018/646"⟩, ⟨1176, "DU/2005/565"⟩, ⟨1280, "DU/1960/168"⟩, ⟨1343, "DU/2018/646"⟩, ⟨1350, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1357, "DU/2004/94"⟩, ⟨1358, "DU/2004/94"⟩, ⟨1359, "DU/2004/94"⟩, ⟨1361, "DU/2004/94"⟩, ⟨1363, "DU/2004/94"⟩, ⟨1364, "DU/2004/94"⟩, ⟨1367, "DU/2004/94"⟩, ⟨1368, "DU/2004/94"⟩, ⟨1371, "DU/2004/94"⟩, ⟨1378, "DU/2004/94"⟩, ⟨1379, "DU/2004/94"⟩, ⟨1380, "DU/2004/94"⟩, ⟨1386, "DU/2004/94"⟩, ⟨1406, "DU/2004/94"⟩, ⟨1412, "DU/2004/94"⟩, ⟨1414, "DU/2004/94"⟩, ⟨1418, "DU/2004/94"⟩, ⟨1421, "DU/2004/94"⟩, ⟨1423, "DU/2004/94"⟩, ⟨1426, "DU/2004/94"⟩, ⟨1428, "DU/2004/94"⟩, ⟨1431, "DU/2004/94"⟩, ⟨1433, "DU/2004/94"⟩, ⟨1436, "DU/2004/94"⟩, ⟨1437, "DU/2004/94"⟩, ⟨1441, "DU/2004/94"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_455
