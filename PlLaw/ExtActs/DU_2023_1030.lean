import PlLaw.Ext

/-! DU/2023/1030: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1030
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/1997/553"⟩, ⟨8, "DU/2010/1228"⟩, ⟨9, "DU/2010/1228"⟩, ⟨10, "DU/2016/2259"⟩, ⟨14, "DU/2009/1240"⟩, ⟨17, "DU/2018/723"⟩, ⟨18, "DU/2018/723"⟩, ⟨61, "DU/2001/1198"⟩, ⟨68, "DU/2010/1228"⟩, ⟨76, "DU/2010/1228"⟩, ⟨95, "DU/2002/1679"⟩, ⟨96, "DU/1981/101"⟩, ⟨100, "DU/1974/141"⟩, ⟨120, "DU/1997/555"⟩, ⟨123, "DU/1990/179"⟩, ⟨124, "DU/1990/179"⟩, ⟨125, "DU/1990/179"⟩, ⟨127, "DU/2002/676"⟩, ⟨128, "DU/2002/676"⟩, ⟨129, "DU/2002/676"⟩, ⟨141, "DU/2019/125"⟩, ⟨158, "DU/1960/168"⟩, ⟨163, "DU/1966/151"⟩, ⟨165, "DU/1997/555"⟩, ⟨180, "DU/1997/555"⟩, ⟨196, "DU/1960/168"⟩, ⟨210, "DU/1964/296"⟩, ⟨213, "DU/1964/296"⟩, ⟨215, "DU/1960/168"⟩, ⟨217, "DU/2018/1000"⟩, ⟨219, "DU/1966/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1030
