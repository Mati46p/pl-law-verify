import PlLaw.Ext

/-! DU/2015/1649: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1649
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2011/1054" => .uchylony
  | "DU/2011/721" => .uchylony
  | "DU/2012/1137" => .uchylony
  | "DU/2012/1314" => .uchylony
  | "DU/2012/361" => .uchylony
  | "DU/2013/186" => .uchylony
  | "DU/2014/1619" => .uchylony
  | "DU/2014/752" => .uchylony
  | "DU/2015/121" => .uchylony
  | "DU/2015/1358" => .obowiazujacy
  | "DU/2015/1607" => .obowiazujacy
  | "DU/2015/553" => .uchylony
  | "DU/2015/584" => .uchylony
  | "DU/2015/613" => .uchylony
  | "DU/2015/614" => .uchylony
  | "DU/2015/704" => .uchylony
  | "DU/2015/783" => .uchylony
  | "DU/2015/858" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/926"⟩, ⟨353, "DU/1966/151"⟩, ⟨356, "DU/1991/24"⟩, ⟨373, "DU/1995/702"⟩, ⟨380, "DU/1997/602"⟩, ⟨381, "DU/1997/776"⟩, ⟨385, "DU/1998/887"⟩, ⟨396, "DU/1999/930"⟩, ⟨397, "DU/2004/535"⟩, ⟨404, "DU/2004/622"⟩, ⟨409, "DU/2006/1119"⟩, ⟨412, "DU/2015/1358"⟩, ⟨412, "DU/2015/1607"⟩, ⟨412, "DU/2006/1635"⟩, ⟨413, "DU/2009/11"⟩, ⟨439, "DU/1991/350"⟩, ⟨440, "DU/1991/350"⟩, ⟨441, "DU/1991/350"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/613"⟩, ⟨353, "DU/2014/1619"⟩, ⟨356, "DU/2015/704"⟩, ⟨357, "DU/2015/553"⟩, ⟨357, "DU/1991/442"⟩, ⟨373, "DU/2012/1314"⟩, ⟨380, "DU/2012/1137"⟩, ⟨381, "DU/2011/721"⟩, ⟨385, "DU/2015/121"⟩, ⟨396, "DU/2013/186"⟩, ⟨397, "DU/2011/1054"⟩, ⟨404, "DU/2015/858"⟩, ⟨408, "DU/2015/584"⟩, ⟨408, "DU/2004/1807"⟩, ⟨409, "DU/2015/614"⟩, ⟨412, "DU/2015/783"⟩, ⟨413, "DU/2014/752"⟩, ⟨426, "DU/1997/117"⟩, ⟨439, "DU/2012/361"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1649
