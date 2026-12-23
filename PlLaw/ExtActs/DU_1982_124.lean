import PlLaw.Ext

/-! DU/1982/124: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1982_124
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1963/309" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨25, "DU/2015/1255"⟩, ⟨38, "DU/1964/296"⟩, ⟨38, "DU/1997/555"⟩, ⟨38, "DU/2002/1270"⟩, ⟨48, "DU/2001/1070"⟩, ⟨53, "DU/2002/1069"⟩, ⟨54, "DU/2002/1069"⟩, ⟨55, "DU/2002/1069"⟩, ⟨118, "DU/1997/553"⟩, ⟨167, "DU/2018/1000"⟩, ⟨256, "DU/2020/2320"⟩, ⟨259, "DU/2001/1070"⟩, ⟨261, "DU/2001/1070"⟩, ⟨317, "DU/2020/2320"⟩, ⟨328, "DU/2002/1069"⟩, ⟨403, "DU/2015/1255"⟩, ⟨461, "DU/1982/145"⟩, ⟨465, "DU/1982/145"⟩, ⟨472, "DU/1982/145"⟩, ⟨488, "DU/2006/1592"⟩, ⟨561, "DU/2002/1069"⟩, ⟨580, "DU/1960/168"⟩, ⟨609, "DU/2001/1198"⟩, ⟨614, "DU/2019/2019"⟩, ⟨639, "DU/1960/168"⟩, ⟨648, "DU/2002/1679"⟩, ⟨717, "DU/1960/168"⟩, ⟨738, "DU/1982/145"⟩, ⟨752, "DU/2019/2019"⟩, ⟨796, "DU/1982/145"⟩, ⟨872, "DU/1960/168"⟩, ⟨889, "DU/1960/168"⟩, ⟨998, "DU/1997/555"⟩, ⟨1000, "DU/1997/555"⟩, ⟨1045, "DU/1964/296"⟩, ⟨1079, "DU/1997/555"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1090, "DU/1963/309"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1982_124
