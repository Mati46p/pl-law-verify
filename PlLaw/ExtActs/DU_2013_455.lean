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
  | "DU/2025/1168" => .obowiazujacy
  | "DU/2025/1709" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨61, "DU/2020/425"⟩, ⟨115, "DU/1960/168"⟩, ⟨144, "DU/2016/542"⟩, ⟨339, "DU/2011/322"⟩, ⟨351, "DU/2018/646"⟩, ⟨365, "DU/2004/535"⟩, ⟨370, "DU/2014/827"⟩, ⟨377, "DU/2018/646"⟩, ⟨403, "DU/2005/565"⟩, ⟨560, "DU/1960/168"⟩, ⟨567, "DU/2004/622"⟩, ⟨712, "DU/2006/1225"⟩, ⟨750, "DU/2018/646"⟩, ⟨775, "DU/2005/565"⟩, ⟨806, "DU/2018/646"⟩, ⟨816, "DU/2005/565"⟩, ⟨962, "DU/2002/1360"⟩, ⟨974, "DU/2004/76"⟩, ⟨982, "DU/1960/168"⟩, ⟨1091, "DU/2005/565"⟩, ⟨1100, "DU/2018/646"⟩, ⟨1125, "DU/2005/565"⟩, ⟨1156, "DU/2018/646"⟩, ⟨1165, "DU/2005/565"⟩, ⟨1261, "DU/1960/168"⟩, ⟨1317, "DU/2018/646"⟩, ⟨1324, "DU/2001/1148"⟩, ⟨1433, "DU/2025/1168"⟩, ⟨1434, "DU/2025/1709"⟩, ⟨1490, "DU/2025/1697"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1331, "DU/2004/94"⟩, ⟨1332, "DU/2004/94"⟩, ⟨1333, "DU/2004/94"⟩, ⟨1335, "DU/2004/94"⟩, ⟨1337, "DU/2004/94"⟩, ⟨1338, "DU/2004/94"⟩, ⟨1341, "DU/2004/94"⟩, ⟨1342, "DU/2004/94"⟩, ⟨1345, "DU/2004/94"⟩, ⟨1352, "DU/2004/94"⟩, ⟨1354, "DU/2004/94"⟩, ⟨1360, "DU/2004/94"⟩, ⟨1388, "DU/2004/94"⟩, ⟨1391, "DU/2004/94"⟩, ⟨1394, "DU/2004/94"⟩, ⟨1396, "DU/2004/94"⟩, ⟨1399, "DU/2004/94"⟩, ⟨1401, "DU/2004/94"⟩, ⟨1404, "DU/2004/94"⟩, ⟨1406, "DU/2004/94"⟩, ⟨1409, "DU/2004/94"⟩, ⟨1414, "DU/2004/94"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_455
