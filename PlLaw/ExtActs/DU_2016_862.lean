import PlLaw.Ext

/-! DU/2016/862: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_862
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1969/94" => .uchylony
  | "DU/1982/230" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/763" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2025/820" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1997/553"⟩, ⟨38, "DU/2022/1700"⟩, ⟨57, "DU/2022/1700"⟩, ⟨59, "DU/2022/1700"⟩, ⟨62, "DU/2022/1700"⟩, ⟨85, "DU/2000/580"⟩, ⟨92, "DU/2022/1700"⟩, ⟨133, "DU/2022/1700"⟩, ⟨134, "DU/2022/1700"⟩, ⟨135, "DU/2022/1700"⟩, ⟨143, "DU/2000/580"⟩, ⟨150, "DU/1960/168"⟩, ⟨154, "DU/2005/1485"⟩, ⟨158, "DU/2005/1485"⟩, ⟨163, "DU/1990/179"⟩, ⟨168, "DU/2017/59"⟩, ⟨277, "DU/1990/179"⟩, ⟨278, "DU/2001/1353"⟩, ⟨302, "DU/2005/1493"⟩, ⟨302, "DU/1982/230"⟩, ⟨302, "DU/1994/535"⟩, ⟨303, "DU/2005/1485"⟩, ⟨305, "DU/2005/1485"⟩, ⟨310, "DU/1997/152"⟩, ⟨312, "DU/2011/1039"⟩, ⟨313, "DU/1994/535"⟩, ⟨314, "DU/2001/763"⟩, ⟨315, "DU/2004/593"⟩, ⟨316, "DU/2022/1700"⟩, ⟨320, "DU/2012/1529"⟩, ⟨324, "DU/1997/555"⟩, ⟨327, "DU/2001/1070"⟩, ⟨328, "DU/2016/177"⟩, ⟨329, "DU/1997/555"⟩, ⟨405, "DU/2017/59"⟩, ⟨419, "DU/2022/1700"⟩, ⟨422, "DU/2005/1485"⟩, ⟨450, "DU/1997/555"⟩, ⟨456, "DU/2025/820"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨440, "DU/1969/94"⟩, ⟨441, "DU/1969/94"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_862
