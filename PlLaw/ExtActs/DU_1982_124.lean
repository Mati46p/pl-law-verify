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
def okRefs : List ExtRef := [⟨25, "DU/2015/1255"⟩, ⟨38, "DU/1964/296"⟩, ⟨38, "DU/1997/555"⟩, ⟨38, "DU/2002/1270"⟩, ⟨48, "DU/2001/1070"⟩, ⟨53, "DU/2002/1069"⟩, ⟨54, "DU/2002/1069"⟩, ⟨55, "DU/2002/1069"⟩, ⟨118, "DU/1997/553"⟩, ⟨167, "DU/2018/1000"⟩, ⟨261, "DU/2020/2320"⟩, ⟨264, "DU/2001/1070"⟩, ⟨266, "DU/2001/1070"⟩, ⟨322, "DU/2020/2320"⟩, ⟨333, "DU/2002/1069"⟩, ⟨408, "DU/2015/1255"⟩, ⟨466, "DU/1982/145"⟩, ⟨470, "DU/1982/145"⟩, ⟨477, "DU/1982/145"⟩, ⟨493, "DU/2006/1592"⟩, ⟨566, "DU/2002/1069"⟩, ⟨585, "DU/1960/168"⟩, ⟨614, "DU/2001/1198"⟩, ⟨619, "DU/2019/2019"⟩, ⟨644, "DU/1960/168"⟩, ⟨653, "DU/2002/1679"⟩, ⟨722, "DU/1960/168"⟩, ⟨743, "DU/1982/145"⟩, ⟨757, "DU/2019/2019"⟩, ⟨801, "DU/1982/145"⟩, ⟨877, "DU/1960/168"⟩, ⟨894, "DU/1960/168"⟩, ⟨1003, "DU/1997/555"⟩, ⟨1005, "DU/1997/555"⟩, ⟨1050, "DU/1964/296"⟩, ⟨1084, "DU/1997/555"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1095, "DU/1963/309"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1982_124
