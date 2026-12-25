import PlLaw.Ext

/-! DU/1982/210: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1982_210
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1961/61" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/80" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨21, "DU/2000/983"⟩, ⟨22, "DU/2003/2221"⟩, ⟨49, "DU/2020/2320"⟩, ⟨50, "DU/2018/723"⟩, ⟨50, "DU/1964/93"⟩, ⟨64, "DU/2001/27"⟩, ⟨68, "DU/2020/2320"⟩, ⟨94, "DU/2020/2320"⟩, ⟨105, "DU/1964/93"⟩, ⟨155, "DU/2008/1570"⟩, ⟨213, "DU/2001/27"⟩, ⟨215, "DU/1974/141"⟩, ⟨249, "DU/1974/141"⟩, ⟨268, "DU/2001/27"⟩, ⟨316, "DU/1997/939"⟩, ⟨332, "DU/1960/168"⟩, ⟨354, "DU/1983/173"⟩, ⟨453, "DU/2016/996"⟩, ⟨503, "DU/1964/93"⟩, ⟨513, "DU/1982/80"⟩, ⟨568, "DU/1964/93"⟩, ⟨572, "DU/1964/93"⟩, ⟨596, "DU/1974/141"⟩, ⟨604, "DU/1974/141"⟩, ⟨608, "DU/1974/141"⟩, ⟨626, "DU/1974/141"⟩, ⟨640, "DU/1974/141"⟩, ⟨644, "DU/1974/141"⟩, ⟨706, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨781, "DU/1961/61"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1982_210
