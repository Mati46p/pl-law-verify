import PlLaw.Ext

/-! DU/1982/145: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1982_145
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨41, "DU/2001/1070"⟩, ⟨45, "DU/2002/1069"⟩, ⟨46, "DU/2002/1069"⟩, ⟨47, "DU/2002/1069"⟩, ⟨69, "DU/1997/553"⟩, ⟨136, "DU/2020/2320"⟩, ⟨139, "DU/2001/1070"⟩, ⟨141, "DU/2001/1070"⟩, ⟨154, "DU/2006/1592"⟩, ⟨174, "DU/1982/124"⟩, ⟨178, "DU/1982/124"⟩, ⟨185, "DU/1982/124"⟩, ⟨209, "DU/1960/168"⟩, ⟨231, "DU/1960/168"⟩, ⟨269, "DU/1982/124"⟩, ⟨270, "DU/1982/124"⟩, ⟨287, "DU/1960/168"⟩, ⟨296, "DU/2002/1679"⟩, ⟨365, "DU/1960/168"⟩, ⟨396, "DU/2019/2019"⟩, ⟨439, "DU/1982/124"⟩, ⟨512, "DU/1960/168"⟩, ⟨552, "DU/2015/1255"⟩, ⟨614, "DU/2002/1069"⟩, ⟨616, "DU/1964/296"⟩, ⟨616, "DU/1997/555"⟩, ⟨616, "DU/1960/168"⟩, ⟨616, "DU/2002/1270"⟩, ⟨666, "DU/2015/1255"⟩, ⟨679, "DU/1964/296"⟩, ⟨679, "DU/1960/168"⟩, ⟨683, "DU/2005/565"⟩, ⟨709, "DU/1974/141"⟩, ⟨806, "DU/1964/296"⟩, ⟨829, "DU/1997/555"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1982_145
