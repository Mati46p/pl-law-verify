import PlLaw.Ext

/-! DU/1997/555: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_555
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2007/850" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2015/21" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨89, "DU/1964/59"⟩, ⟨212, "DU/1964/59"⟩, ⟨218, "DU/2015/21"⟩, ⟨219, "DU/2015/21"⟩, ⟨220, "DU/2015/21"⟩, ⟨291, "DU/2011/887"⟩, ⟨292, "DU/2011/887"⟩, ⟨295, "DU/2015/1255"⟩, ⟨300, "DU/1990/462"⟩, ⟨300, "DU/1990/179"⟩, ⟨300, "DU/2022/655"⟩, ⟨301, "DU/2016/904"⟩, ⟨364, "DU/1964/93"⟩, ⟨392, "DU/1971/114"⟩, ⟨442, "DU/1964/296"⟩, ⟨469, "DU/2001/1070"⟩, ⟨533, "DU/2012/1529"⟩, ⟨546, "DU/2012/1529"⟩, ⟨548, "DU/2012/1529"⟩, ⟨763, "DU/1997/152"⟩, ⟨763, "DU/2009/417"⟩, ⟨927, "DU/1990/179"⟩, ⟨959, "DU/2024/1221"⟩, ⟨963, "DU/2005/1485"⟩, ⟨1060, "DU/1997/553"⟩, ⟨1063, "DU/2024/1221"⟩, ⟨1259, "DU/1997/553"⟩, ⟨1261, "DU/2002/1204"⟩, ⟨1340, "DU/1964/296"⟩, ⟨1344, "DU/2007/850"⟩, ⟨1354, "DU/2002/1661"⟩, ⟨1395, "DU/2015/21"⟩, ⟨1396, "DU/2015/21"⟩, ⟨1573, "DU/1990/179"⟩, ⟨1574, "DU/1990/179"⟩, ⟨2477, "DU/1964/93"⟩, ⟨2500, "DU/1964/296"⟩, ⟨3712, "DU/2015/21"⟩, ⟨3868, "DU/1998/1117"⟩, ⟨3871, "DU/1998/1117"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_555
